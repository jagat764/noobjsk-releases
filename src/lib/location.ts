/**
 * In-page geolocation helper.
 *
 * Android's WebView fails a page's navigator.geolocation call silently when the app
 * has no location permission (or the user turned location off in NoobJSK's settings).
 * This script is injected before the page's own scripts run, wraps the geolocation
 * API, and shows a small friendly banner inside the page whenever a request is
 * refused — so the visitor sees why nothing happened instead of a dead button.
 *
 * It never fakes a position: a refused request still fails with PERMISSION_DENIED.
 */

const BANNER_ID = '__noobjsk_location_notice';

function bannerScript(): string {
  return `
(function () {
  if (window.__noobjskLocationHelper) return;
  window.__noobjskLocationHelper = true;

  var BANNER_ID = ${JSON.stringify(BANNER_ID)};

  function removeBanner() {
    var old = document.getElementById(BANNER_ID);
    if (old && old.parentNode) old.parentNode.removeChild(old);
  }

  function showNotice(message) {
    if (!document.body) {
      document.addEventListener('DOMContentLoaded', function () { showNotice(message); }, { once: true });
      return;
    }
    removeBanner();
    var box = document.createElement('div');
    box.id = BANNER_ID;
    box.setAttribute('role', 'status');
    box.style.cssText = [
      'position:fixed', 'left:12px', 'right:12px', 'bottom:16px', 'z-index:2147483647',
      'background:#1B2233', 'color:#F5F7FF', 'font:14px/1.45 -apple-system,BlinkMacSystemFont,Segoe UI,Roboto,sans-serif',
      'padding:12px 14px', 'border-radius:14px', 'box-shadow:0 8px 24px rgba(0,0,0,.35)',
      'display:flex', 'align-items:center', 'gap:10px', 'max-width:520px', 'margin:0 auto'
    ].join(';');
    var text = document.createElement('span');
    text.style.cssText = 'flex:1';
    text.textContent = message;
    var close = document.createElement('button');
    close.type = 'button';
    close.textContent = '\\u2715';
    close.setAttribute('aria-label', 'Dismiss');
    close.style.cssText = 'background:transparent;border:0;color:#A9B4CC;font-size:16px;padding:4px 6px;cursor:pointer';
    close.onclick = removeBanner;
    box.appendChild(text);
    box.appendChild(close);
    document.body.appendChild(box);
    setTimeout(removeBanner, 8000);
  }

  window.__noobjskShowLocationNotice = showNotice;

  var allowed = window.__noobjskLocationAllowed !== false;
  var deniedMessage = allowed
    ? 'Location is off for this site. Allow location access in NoobJSK to share your position.'
    : 'Location access is turned off in NoobJSK. Turn it on in Settings to let sites use your location.';

  function fail(cb, message) {
    showNotice(message);
    if (typeof cb === 'function') {
      try {
        cb({
          code: 1,
          message: message,
          PERMISSION_DENIED: 1,
          POSITION_UNAVAILABLE: 2,
          TIMEOUT: 3
        });
      } catch (e) {}
    }
  }

  if (navigator.geolocation) {
    var geo = navigator.geolocation;
    var realGet = geo.getCurrentPosition.bind(geo);
    var realWatch = geo.watchPosition.bind(geo);

    geo.getCurrentPosition = function (success, error, options) {
      if (!allowed) { fail(error, deniedMessage); return; }
      return realGet(success, function (err) {
        if (err && err.code === 1) { fail(error, deniedMessage); return; }
        if (typeof error === 'function') error(err);
      }, options);
    };

    geo.watchPosition = function (success, error, options) {
      if (!allowed) { fail(error, deniedMessage); return 0; }
      return realWatch(success, function (err) {
        if (err && err.code === 1) { fail(error, deniedMessage); return; }
        if (typeof error === 'function') error(err);
      }, options);
    };
  }
})();
true;
`;
}

/** Script injected before page scripts: sets the allowed flag and installs the wrapper. */
export function locationHelperScript(allowed: boolean): string {
  return `window.__noobjskLocationAllowed = ${allowed ? 'true' : 'false'};\n${bannerScript()}`;
}
