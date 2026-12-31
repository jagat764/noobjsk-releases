/*
 * Noob_JSK capture bridge (v12)
 * ---------------------------------------------------------------------------
 * Injected into every document by CapHook.armBridge() via evaluateJavascript.
 *
 * CONTRACT
 *   V below must equal CapBridge.VERSION. Bumping one without the other is a
 *   silent failure that makes the self-test's T1_bridge fail on a build where
 *   everything is actually working.
 *
 * THE v6 BUG THIS FIXES (the "v() missing" signature)
 *   v6 opened with:
 *
 *       var B = window.NoobCap;
 *
 *   That is a PARSE-TIME capture. If the object was not yet visible when this
 *   file was evaluated - which is exactly what happens when the script is
 *   injected before the document exists, or when the host installs the
 *   interface a moment later - then B was permanently undefined for the whole
 *   lifetime of that document. Every wrapper then threw on `B.req(...)`, each
 *   inside its own try/catch, so nothing installed and nothing reported.
 *
 *   The self-test showed the contradiction directly: T0a_bridge PASS (the
 *   object IS on window) while T1_bridge FAIL "v() missing" and every wrapper
 *   FAIL. Two different objects were being looked at: the page resolved
 *   window.NoobCapTest lazily and found it, while this script held a stale
 *   undefined reference to window.NoobCap.
 *
 *   Now the bridge is resolved LAZILY at every single use through B(), never
 *   cached. A late install is therefore harmless.
 *
 * SECOND v6 BUG: the install block was one big try/catch. A throw in the XHR
 *   wrapper aborted the fetch/form/beacon/websocket wrappers too, and the
 *   single outer catch reported one error for five failures. Each wrapper is
 *   now installed in its own guard and reports its own outcome, so a partial
 *   install is visible as a partial install instead of a total silence.
 */
(function () {
  var V = '12';

  /*
   * LAZY bridge resolution. Never cache the object: it may be installed after
   * this script runs, and a cached undefined is unrecoverable.
   */
  function B() {
    try { return window.NoobCap || null; } catch (e) { return null; }
  }

  function fail(msg, line) {
    try {
      var b = B();
      if (b && b.err) b.err(String(msg), String(line || 0));
    } catch (e) {}
    try { window.__njcapErr = String(msg) + ' @' + String(line || 0); } catch (e) {}
  }

  /* Per-wrapper install outcomes, reported to the self-test. */
  var INST = { xhr: 'n', fetch: 'n', form: 'n', beacon: 'n', ws: 'n' };
  var ERRS = [];

  /*
   * v8: BRIDGE DIAGNOSTICS.
   * Every wrapper -> bridge call used to fail invisibly (each is inside a
   * try/catch, by design - capture must never break the page). That made four
   * completely different faults look identical to the self-test: the wrapper
   * never fired, the bridge method was missing, the row did not exist yet, or
   * the DB insert threw. These counters make each link observable so the
   * self-test can name the broken one instead of reporting "no row stored".
   */
  var DIAG = {
    req: 0, resp: 0, ws: 0, doc: 0,   /* bridge calls attempted */
    lasterr: '',                       /* last bridge-side exception */
    lastreq: '',                       /* last request reported */
    lastresp: '',                      /* last response reported */
    lastws: '',                        /* last websocket reported */
    /* v9: per-request body outcome, keyed by "METHOD url". This is the field
     * that turns "row STORED but body state=0" into a named cause: the value
     * is whatever CapBridge.req() returned (stored / parked / no-row /
     * no-store / bad-url / err:Class). v8 made req() return void, so the
     * wrapper had no idea whether its body landed and could only report the
     * catch-all "wrapper did not reach the bridge". */
    bodies: {},                        /* key -> {st, enc, len, at} */
    bodylist: []                       /* ordered recent keys, newest last */
  };

  function bodyKey(m, u) {
    return String(m || 'GET').toUpperCase() + ' ' + String(u || '');
  }

  /*
   * Record what the bridge said about one request body.
   * Keeps the newest BODYLOG entries only, so a chatty page cannot grow this
   * without bound.
   */
  var BODYLOG = 24;
  function noteBody(m, u, st, enc, n) {
    try {
      var k = bodyKey(m, u);
      DIAG.bodies[k] = { st: String(st), enc: String(enc), len: n | 0,
                         at: (new Date()).getTime() };
      DIAG.bodylist.push(k);
      while (DIAG.bodylist.length > BODYLOG) {
        var drop = DIAG.bodylist.shift();
        if (DIAG.bodylist.indexOf(drop) < 0) delete DIAG.bodies[drop];
      }
    } catch (e) {}
  }

  /** Compact listing of the last body outcomes, for the self-test. */
  function bodyDump() {
    try {
      var out = [], seen = 0;
      for (var i = DIAG.bodylist.length - 1; i >= 0 && seen < 6; i--) {
        var k = DIAG.bodylist[i], b = DIAG.bodies[k];
        if (!b) continue;
        out.push(k.substring(0, 46) + ' [' + b.st + ' ' + b.enc
          + ' ' + b.len + 'B]');
        seen++;
      }
      return out.join(' ; ');
    } catch (e) { return ''; }
  }

  function diagHit(k) {
    try { DIAG[k] = (DIAG[k] || 0) + 1; } catch (e) {}
  }

  function diagErr(where, e) {
    try {
      DIAG.lasterr = where + ': ' + ((e && e.message) || String(e));
    } catch (e2) {}
  }

  /*
   * Publish everything the self-test needs on ONE stable global.
   *
   * THE v7 BUG: the script wrote window.__njcapInst (correct) but the
   * self-test ran its T0b probe at PARSE time, before injection at
   * onPageFinished - so it read undefined and printed the malformed
   * "script v | no install table". The self-test now reads __njcapInstall
   * inside run(), i.e. only after this marker exists.
   */
  function publish() {
    try {
      window.__njcapInstall = {
        v: V,
        xhr: INST.xhr, fetch: INST.fetch, form: INST.form,
        beacon: INST.beacon, ws: INST.ws,
        errors: ERRS.join(' | '),
        req: DIAG.req, resp: DIAG.resp, ws_sent: DIAG.ws, doc: DIAG.doc,
        lasterr: DIAG.lasterr,
        /* v9: the per-request body outcomes, so the self-test can name the
         * exact broken link for a POST instead of "wrapper did not reach
         * the bridge". */
        bodies: bodyDump(),
        bodycount: DIAG.bodylist.length,
        at: (new Date()).getTime()
      };
      window.__njcapVer = V;
      window.__njcapInst = INST;   /* kept for older readers */
    } catch (e) {}
  }

  function mark(k, ok, why) {
    INST[k] = ok ? 'y' : 'n';
    if (!ok && why) ERRS.push(k + ': ' + why);
  }

  /*
   * The injection marker. Written BEFORE the bridge check, so the self-test can
   * always tell "script never ran" from "script ran but the bridge was absent".
   * v6 wrote this after the `if (!B) return;` early exit, which is why a missing
   * bridge produced no marker at all and looked identical to no injection.
   */
  try {
    window.__njcapVer = V;
    window.__njcapInst = INST;
  } catch (e) {}

  if (window.__njcap7) {
    /*
     * Already installed in this document. This path matters more than it looks.
     *
     * BUG FIXED IN v9: CapHook.injectForTest() calls CapBridge.resetState()
     * (which clears `installed`) and THEN evaluateJavascript(). The self-test
     * injects twice - once before loadDataWithBaseURL and again at
     * onPageFinished - so the second injection took this early-return branch,
     * never called ready(), and `script installed` read "no" for a script that
     * had installed perfectly. It also never re-published, so a reader looking
     * at the marker after the second injection saw stale counters.
     *
     * So: republish, re-arm ready(), and re-report. Cheap and idempotent.
     */
    try {
      window.__njcapReinject = (window.__njcapReinject || 0) + 1;
    } catch (e) {}
    publish();
    try {
      var b0 = B();
      if (b0 && b0.ready) b0.ready();
      if (b0 && b0.beat) b0.beat('njcap v' + V + ' already present; re-reported');
      if (b0 && b0.reinst) b0.reinst(window.__njcapReinject || 1);
    } catch (e) {}
    try {
      if (document.readyState !== 'loading' && document.documentElement) {
        var snapH = document.documentElement.outerHTML;
        var snapHref = location.href;
        if (snapH && snapH.length
          && (snapHref.indexOf('http://') === 0 || snapHref.indexOf('https://') === 0)) {
          var snapKey2 = snapHref + '|' + snapH.length;
          if (window.__njcapSnapKey !== snapKey2) {
            window.__njcapSnapKey = snapKey2;
            var b1 = B();
            if (b1 && b1.doc) {
              b1.doc(snapHref, snapH.length > 1048576 ? snapH.substring(0, 1048576) : snapH);
            }
          }
        }
      }
    } catch (e) {}
    return;
  }
  window.__njcap7 = 1;

  var MAXB = 262144;   // 256 KiB per body
  var MAXF = 200;      // max websocket frames kept
  var MAXFL = 4096;    // max chars per websocket frame

  function cut(s) {
    if (s == null) return '';
    s = String(s);
    return s.length > MAXB ? s.substring(0, MAXB) : s;
  }

  /*
   * Resolve a request URL to absolute before reporting it.
   *
   * Page JS hands open()/fetch() whatever string it was given, which is very
   * often RELATIVE ('api/v1/items'). The hook records the ABSOLUTE url WebView
   * resolved, so a literal comparison never matched and every relative-URL XHR
   * silently failed to attach its body.
   */
  function abs(u) {
    try {
      if (!u) return '';
      return new URL(String(u), location.href).href;
    } catch (e) {
      return String(u);
    }
  }

  function b64(buf) {
    try {
      var bytes = new Uint8Array(buf);
      var n = Math.min(bytes.length, MAXB);
      var out = '', chunk = 0x8000;
      for (var i = 0; i < n; i += chunk) {
        out += String.fromCharCode.apply(null, bytes.subarray(i, Math.min(i + chunk, n)));
      }
      return btoa(out);
    } catch (e) {
      return '';
    }
  }

  var FORM_BND = '----NoobCapFormBoundary7MA4YWxkTrZu0gW';
  function serMultipart(fd) {
    var out = '';
    fd.forEach(function (v, k) {
      out += '--' + FORM_BND + '\r\n';
      if (typeof v === 'string') {
        out += 'Content-Disposition: form-data; name="' + k + '"\r\n\r\n' + v + '\r\n';
      } else {
        out += 'Content-Disposition: form-data; name="' + k + '"; filename="'
          + (v && v.name ? v.name : 'blob') + '"\r\n';
        out += 'Content-Type: ' + (v && v.type ? v.type : 'application/octet-stream') + '\r\n\r\n';
        out += '<file size=' + (v && v.size ? v.size : 0) + '>\r\n';
      }
    });
    out += '--' + FORM_BND + '--\r\n';
    return out;
  }
  function serForm(f) {
    try {
      var fd = new FormData(f);
      var encType = String(f.enctype || '').toLowerCase();
      if (encType.indexOf('multipart') >= 0) return [cut(serMultipart(fd)), 'multipart'];
      var parts = [];
      fd.forEach(function (v, k) {
        parts.push(encodeURIComponent(k) + '='
          + encodeURIComponent(typeof v === 'string' ? v : '<file>'));
      });
      return [cut(parts.join('&')), 'form'];
    } catch (e) { return ['', 'error']; }
  }

  /* Serialise a request body into [text, encoding]. */
  function serBody(b) {
    try {
      if (b == null) return ['', 'none'];
      if (typeof b === 'string') return [cut(b), 'text'];
      if (typeof URLSearchParams !== 'undefined' && b instanceof URLSearchParams) {
        return [cut(b.toString()), 'form'];
      }
      if (typeof FormData !== 'undefined' && b instanceof FormData) {
        return [cut(serMultipart(b)), 'multipart'];
      }
      if (typeof Blob !== 'undefined' && b instanceof Blob) {
        return ['<blob type=' + (b.type || '') + ' size=' + b.size + '>', 'blob-meta'];
      }
      if (typeof ArrayBuffer !== 'undefined'
        && (b instanceof ArrayBuffer || ArrayBuffer.isView(b))) {
        var ab = b instanceof ArrayBuffer ? b : b.buffer;
        /* A TypedArray/DataView is often only a slice of a larger buffer.
         * Encoding b.buffer directly leaked adjacent memory into the capture. */
        if (!(b instanceof ArrayBuffer)
          && (b.byteOffset || b.byteLength !== ab.byteLength)) {
          ab = ab.slice(b.byteOffset, b.byteOffset + b.byteLength);
        }
        return [b64(ab), 'base64'];
      }
      return [cut(String(b)), 'text'];
    } catch (e) {
      return ['', 'error'];
    }
  }

  /* Blob bodies need an async read; report them when the read completes. */
  function serBlobAsync(blob, method, url) {
    try {
      if (!blob || blob.size > MAXB) {
        try {
          var b = B();
          if (b && b.req) b.req(method, url, '<blob type=' + (blob && blob.type || '')
            + ' size=' + (blob && blob.size || 0) + '>', 'blob-meta');
        } catch (e) {}
        return;
      }
      var fr = new FileReader();
      fr.onload = function () {
        try {
          var s = String(fr.result || '');
          var comma = s.indexOf(',');
          var b = B();
          if (b && b.req) b.req(method, url, comma >= 0 ? s.substring(comma + 1) : s, 'base64');
        } catch (e) {}
      };
      fr.readAsDataURL(blob);
    } catch (e) {}
  }

  function hdrText(h) {
    try {
      if (!h) return '';
      if (typeof h === 'string') return h;
      var out = '';
      if (typeof h.forEach === 'function') {
        h.forEach(function (v, k) { out += k + ': ' + v + '\n'; });
      }
      return out;
    } catch (e) {
      return '';
    }
  }

  /* Send a request body, tolerating a bridge that is not there yet. */
  function sendReq(m, u, body, enc) {
    try {
      var b = B();
      if (!b) {
        diagErr('req', 'bridge object absent at send time');
        noteBody(m, u, 'no-bridge', enc, 0);
        return 'no-bridge';
      }
      if (!b.req) {
        diagErr('req', 'bridge has no req() method - wrong bridge object');
        noteBody(m, u, 'no-method', enc, 0);
        return 'no-method';
      }
      diagHit('req');
      DIAG.lastreq = String(m) + ' ' + String(u);
      /* v9: req() now RETURNS its outcome (stored / parked / no-row / ...).
       * Record it so the self-test can print the actual link that broke
       * instead of a blanket "wrapper did not reach the bridge". */
      var st = b.req(m, u, body, enc);
      st = (st == null) ? 'void' : String(st);
      noteBody(m, u, st, enc, body == null ? 0 : String(body).length);
      if (st === 'err' || st.indexOf('err:') === 0) {
        diagErr('req returned', st);
      }
      return st;
    } catch (e) {
      diagErr('req() threw', e);
      noteBody(m, u, 'threw', enc, 0);
      return 'threw';
    }
  }

  /* Send a response body. Same diagnostic treatment as sendReq. */
  function sendResp(m, u, status, headers, body, enc) {
    try {
      var b = B();
      if (!b) {
        diagErr('resp', 'bridge object absent at send time');
        return;
      }
      if (!b.resp) {
        diagErr('resp', 'bridge has no resp() method - wrong bridge object');
        return;
      }
      diagHit('resp');
      DIAG.lastresp = String(m) + ' ' + String(u) + ' -> ' + status;
      b.resp(m, u, status, headers, body, enc);
    } catch (e) {
      diagErr('resp() threw', e);
    }
  }

  /* ---------------------------------------------------------------- XHR --- */
  try {
    var X = window.XMLHttpRequest && window.XMLHttpRequest.prototype;
    if (X && X.open && X.send) {
      var xo = X.open, xs = X.send;

      X.open = function (m, u) {
        try {
          this.__njm = String(m || 'GET').toUpperCase();
          this.__nju = abs(u);
        } catch (e) {}
        return xo.apply(this, arguments);
      };

      X.send = function (b) {
        try {
          var m = this.__njm || 'GET';
          var u = this.__nju || '';
          if (u) {
            if (typeof Blob !== 'undefined' && b instanceof Blob) {
              serBlobAsync(b, m, u);
            } else {
              var r = serBody(b);
              sendReq(m, u, r[0], r[1]);
            }
            var self = this;
            /*
             * BUG FIXED IN v9: responseType is not readable back reliably on
             * every WebView build, and reading it inside loadend meant a
             * `json` response whose type was mis-reported produced
             * JSON.stringify(undefined) === undefined, which String() turned
             * into the literal "undefined" stored as the body.
             *
             * Capture the type at send() time and guard the stringify.
             */
            var wantRt = '';
            try { wantRt = String(self.responseType || ''); } catch (e) {}
            this.addEventListener('loadend', function () {
              try {
                var body = '', enc = 'text';
                var rt = wantRt;
                if (rt === '' || rt === 'text') {
                  body = self.responseText;
                } else if (rt === 'json') {
                  var jr = self.response;
                  body = (jr == null) ? '' : JSON.stringify(jr);
                } else if (rt === 'arraybuffer') {
                  body = b64(self.response);
                  enc = 'base64';
                } else if (rt === 'blob') {
                  body = '<blob response>';
                  enc = 'meta';
                } else {
                  body = '<' + rt + ' response>';
                  enc = 'meta';
                }
                sendResp(m, u, self.status || 0,
                  self.getAllResponseHeaders ? self.getAllResponseHeaders() : '',
                  cut(body), enc);
              } catch (e) { diagErr('xhr loadend', e); }
            });
          }
        } catch (e) {}
        return xs.apply(this, arguments);
      };
      X.send.__njcap = 1;
      mark('xhr', true);
    } else {
      mark('xhr', false, 'XMLHttpRequest.prototype.open/send unavailable');
    }
  } catch (e) {
    mark('xhr', false, (e && e.message) || String(e));
  }

  /* -------------------------------------------------------------- fetch --- */
  try {
    if (window.fetch) {
      var of = window.fetch;
      window.fetch = function (input, init) {
        var u = '', m = 'GET';
        try {
          var raw = (typeof input === 'string') ? input : (input && input.url) || '';
          u = abs(raw);
          m = String((init && init.method) || (input && input.method) || 'GET').toUpperCase();
          if (u) {
            var b = init && init.body;
            if (b != null) {
              if (typeof Blob !== 'undefined' && b instanceof Blob) {
                serBlobAsync(b, m, u);
              } else {
                var r = serBody(b);
                sendReq(m, u, r[0], r[1]);
              }
            }
          }
        } catch (e) {}

        var p = of.apply(this, arguments);
        try {
          if (u && p && p.then) {
            p.then(function (res) {
              try {
                var ct = '';
                var cl = -1;
                try {
                  var hd = res.headers;
                  ct = (hd && hd.get) ? String(hd.get('content-type') || '').toLowerCase() : '';
                  var v = (hd && hd.get) ? hd.get('content-length') : null;
                  if (v != null) cl = parseInt(v, 10) || -1;
                } catch (e) {}
                /* Cloning a video/download or >256KiB response into a JS
                 * string caused memory spikes and page freezes. */
                var textual = !ct || /^(text\/|application\/(json|xml|x-www-form-urlencoded|javascript|ecmascript|graphql))|\+json|\+xml/i.test(ct);
                if (!textual || cl > MAXB) return;
                var c = res.clone();
                c.text().then(function (t) {
                  try {
                    if (t && t.length > MAXB) return;
                    sendResp(m, u, res.status || 0, hdrText(res.headers), cut(t), 'text');
                  } catch (e) { diagErr('fetch body', e); }
                }).catch(function () {});
              } catch (e) {}
            }).catch(function () {});
          }
        } catch (e) {}
        return p;
      };
      window.fetch.__njcap = 1;
      mark('fetch', true);
    } else {
      mark('fetch', false, 'window.fetch unavailable');
    }
  } catch (e) {
    mark('fetch', false, (e && e.message) || String(e));
  }

  /* ------------------------------------------------------- form submit --- */
  try {
    if (window.HTMLFormElement && HTMLFormElement.prototype.submit) {
      var ofs = HTMLFormElement.prototype.submit;
      HTMLFormElement.prototype.submit = function () {
        try {
          var f = this;
          var act = abs(f.action || location.href);
          var m = String(f.method || 'GET').toUpperCase();
          var r = serForm(f);
          this.__njcapAt = (new Date()).getTime();
          sendReq(m, String(act), r[0], r[1]);
        } catch (e) {}
        return ofs.apply(this, arguments);
      };
      HTMLFormElement.prototype.submit.__njcap = 1;
      mark('form', true);
    } else {
      mark('form', false, 'HTMLFormElement.prototype.submit unavailable');
    }
  } catch (e) {
    mark('form', false, (e && e.message) || String(e));
  }

  /*
   * ----------------------------------------------------- submit event --- *
   * Most forms are submitted by clicking a submit button, which fires the
   * 'submit' event and does NOT call HTMLFormElement.prototype.submit().
   * Hooking only submit() silently missed nearly all user form submissions.
   * The __njcapAt marker prevents double-reporting when both paths fire.
   */
  try {
    if (window.document && document.addEventListener) {
      document.addEventListener('submit', function (ev) {
        try {
          var f = ev.target;
          if (!f || f.tagName !== 'FORM') return;
          var now = (new Date()).getTime();
          if (f.__njcapAt && now - f.__njcapAt < 250) return;
          f.__njcapAt = now;
          var act = abs(f.action || location.href);
          var m = String(f.method || 'GET').toUpperCase();
          var r = serForm(f);
          sendReq(m, String(act), r[0], r[1]);
        } catch (e) {}
      }, true);
      mark('form', true);
    }
  } catch (e) {}

  /* --------------------------------------------------------- sendBeacon --- */
  try {
    if (navigator.sendBeacon) {
      var ob = navigator.sendBeacon.bind(navigator);
      navigator.sendBeacon = function (u, d) {
        try {
          /*
           * BUG FIXED IN v9: a Blob payload was recorded as
           *   "<blob type=text/plain size=12>"
           * i.e. the SIZE of the beacon body, never the body. Beacons are
           * almost always Blobs, so this meant beacon bodies were never
           * captured at all - which looks exactly like "the wrapper did not
           * fire" because the row exists and the body is empty.
           *
           * serBlobAsync already exists for the XHR path; use it here. Small
           * Blobs are read as base64 through FileReader, and a Blob too large
           * to read is still reported as metadata rather than dropped.
           */
          if (typeof Blob !== 'undefined' && d instanceof Blob) {
            serBlobAsync(d, 'POST', abs(u));
          } else {
            var r = serBody(d);
            sendReq('POST', abs(u), r[0], r[1]);
          }
        } catch (e) {}
        return ob(u, d);
      };
      navigator.sendBeacon.__njcap = 1;
      mark('beacon', true);
    } else {
      mark('beacon', false, 'navigator.sendBeacon unavailable');
    }
  } catch (e) {
    mark('beacon', false, (e && e.message) || String(e));
  }

  /* ---------------------------------------------------------- WebSocket --- */
  try {
    if (window.WebSocket) {
      var OW = window.WebSocket;
      var NW = function (u, p) {
        var ws = (p === undefined) ? new OW(u) : new OW(u, p);
        try {
          var url = String(u);
          var frames = [];
          function frameText(d, dir) {
            if (frames.length >= MAXF) return;
            if (typeof d === 'string') {
              frames.push(dir + cut(d).substring(0, MAXFL));
            } else if (typeof ArrayBuffer !== 'undefined'
              && (d instanceof ArrayBuffer || ArrayBuffer.isView(d))) {
              frames.push(dir + '[binary ' + (d.byteLength || d.size || 0) + ' bytes]');
            } else if (d != null) {
              frames.push(dir + '[binary]');
            }
          }
          ws.addEventListener('message', function (ev) {
            try { frameText(ev.data, '<< '); } catch (e) {}
          });
          var os = ws.send;
          ws.send = function (d) {
            try { frameText(d, '>> '); } catch (e) {}
            return os.apply(ws, arguments);
          };
          /*
           * Report on OPEN as well as close.
           *
           * THE v7 BUG: the only report was on 'close'. A socket that stays
           * open - the normal case for a chat or streaming page, and the exact
           * case in the self-test where close comes 1.2 s after a probe that
           * reads at 900 ms - produced NO ROW AT ALL. The handshake, which is
           * the most valuable part, was lost entirely.
           */
          var reported = false;
          var flushedFrames = 0;
          function flush(closeCode) {
            try {
              if (!closeCode && frames.length === flushedFrames) return;
              flushedFrames = frames.length;
              var b2 = B();
              if (b2 && b2.ws) {
                diagHit('ws');
                DIAG.lastws = String(url);
                b2.ws(url, frames.join('\n'), closeCode || 0);
                reported = true;
                publish();
              } else {
                diagErr('ws', b2 ? 'bridge has no ws() method' : 'bridge object absent');
              }
            } catch (e) { diagErr('ws flush', e); }
          }

          ws.addEventListener('open', function () {
            // Fire immediately: the handshake URL is worth storing even if the
            // socket never closes.
            setTimeout(function () { if (!reported) flush(0); }, 60);
          });
          /* Live sockets used to report zero frames until close. */
          var flushTimer = setInterval(function () {
            if (frames.length > flushedFrames) flush(0);
          }, 1500);
          ws.addEventListener('error', function () {
            if (!reported) flush(0);
          });
          ws.addEventListener('close', function (ev) {
            clearInterval(flushTimer);
            flush((ev && ev.code) || 0);
          });
        } catch (e) {}
        return ws;
      };
      NW.prototype = OW.prototype;
      NW.CONNECTING = 0; NW.OPEN = 1; NW.CLOSING = 2; NW.CLOSED = 3;
      NW.__njcap = 1;
      window.WebSocket = NW;
      mark('ws', true);
    } else {
      mark('ws', false, 'window.WebSocket unavailable');
    }
  } catch (e) {
    mark('ws', false, (e && e.message) || String(e));
  }

  /* ------------------------------------------------ post-render DOM snap --- */
  var lastSnapKey = '';
  function snap(force) {
    try {
      if (document.readyState === 'loading') return;
      var h = document.documentElement ? document.documentElement.outerHTML : '';
      if (h && h.length > 0) {
        var href = location.href;
        var key = href + '|' + h.length + '|' + h.substring(0, 64) + '|' + h.substring(h.length - 64);
        if (!force && key === lastSnapKey) return;
        lastSnapKey = key;
        if (href.indexOf('http://') !== 0 && href.indexOf('https://') !== 0) return;
        var b = B();
        if (b && b.doc) {
          diagHit('doc');
          b.doc(href, h.length > 1048576 ? h.substring(0, 1048576) : h);
        } else {
          diagErr('doc', b ? 'bridge has no doc() method' : 'bridge object absent');
        }
      }
    } catch (e) {}
  }
  function snapLater(ms) {
    try { setTimeout(function () { snap(false); }, ms); } catch (e) {}
  }

  try {
    if (document.readyState === 'complete' || document.readyState === 'interactive') {
      snapLater(400);
      snapLater(1500);
    } else {
      window.addEventListener('load', function () { snapLater(400); snapLater(1500); });
    }
    document.addEventListener('readystatechange', function () {
      if (document.readyState === 'complete' || document.readyState === 'interactive') snapLater(800);
    });
    window.addEventListener('pageshow', function () { snapLater(800); });
    window.addEventListener('beforeunload', function () { snap(true); });
  } catch (e) {}

  /* Publish the install table + diagnostics for the self-test, then report. */
  publish();

  try {
    var bf = B();
    if (bf && bf.ready) bf.ready();
    if (bf && bf.beat) {
      bf.beat('njcap v' + V + ' installed: xhr=' + INST.xhr + ' fetch=' + INST.fetch
        + ' form=' + INST.form + ' beacon=' + INST.beacon + ' ws=' + INST.ws
        + (ERRS.length ? ' | ' + ERRS.join('; ') : ''));
    }
  } catch (e) {}

  /* A missing bridge is reported, not silently returned from - but only after
   * the wrappers are installed, so a late addJavascriptInterface still works. */
  if (!B()) {
    fail('NoobCap bridge object missing at install time (wrappers installed; '
      + 'bodies will be dropped until the interface appears)', 0);
  }
})();
