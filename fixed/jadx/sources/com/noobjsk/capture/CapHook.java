package com.noobjsk.capture;

import android.content.Context;
import android.util.Base64;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import com.noobjsk.capture.CapStore;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.security.cert.X509Certificate;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.FutureTask;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;

/* loaded from: classes.dex */
public final class CapHook {
    private static final int BIN_B64_CAP = 262144;
    static final boolean CAPTURE_BODIES = true;
    private static final String FALLBACK = "(function(){if(window.__njcap4)return;window.__njcap4=1;var B=window.NoobCap;if(!B)return;function p(m,u,b){try{if(u)B.req(String(m||'GET'),String(u),b==null?'':String(b),'text');}catch(e){}}var X=window.XMLHttpRequest&&window.XMLHttpRequest.prototype;if(X&&X.send){var os=X.send,oo=X.open;X.open=function(m,u){try{this.__njm=m;this.__nju=u;}catch(e){}return oo.apply(this,arguments);};X.send=function(b){try{p(this.__njm,this.__nju,typeof b==='string'?b:'');}catch(e){}return os.apply(this,arguments);};X.send.__njcap=1;}if(window.fetch){var of=window.fetch;window.fetch=function(i,o){try{var u=(typeof i==='string')?i:(i&&i.url)||'';var m=(o&&o.method)||(i&&i.method)||'GET';p(m,u,(o&&typeof o.body==='string')?o.body:'');}catch(e){}return of.apply(this,arguments);};window.fetch.__njcap=1;}})();";
    private static final String HOP_HEADERS = "|host|content-length|connection|keep-alive|transfer-encoding|accept-encoding|upgrade|proxy-connection|te|trailer|";
    private static final int REQ_BODY_CAP = 262144;
    private static final int TIMEOUT_MS = 4500;
    private static volatile CapPrefs prefs;
    private static volatile String script;
    private static volatile CapStore store;
    private static final ExecutorService POOL = Executors.newFixedThreadPool(4, new ThreadFactory() { // from class: com.noobjsk.capture.CapHook.1
        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            Thread thread = new Thread(runnable, "noobjsk-cap");
            thread.setDaemon(CapHook.CAPTURE_BODIES);
            return thread;
        }
    });
    private static final String[] FORWARD = {"User-Agent", "Accept", "Accept-Language", "Cookie", "Authorization", "Referer", "Origin"};
    private static final Map<WebView, Boolean> BRIDGED = Collections.synchronizedMap(new WeakHashMap());
    private static final HostnameVerifier PERMISSIVE_HOSTS = new HostnameVerifier() { // from class: com.noobjsk.capture.CapHook.3
        @Override // javax.net.ssl.HostnameVerifier
        public boolean verify(String str, SSLSession sSLSession) {
            return CapHook.CAPTURE_BODIES;
        }
    };

    private CapHook() {
    }

    static void init(WebView webView) {
        if (prefs == null || store == null) {
            synchronized (CapHook.class) {
                if (prefs == null) {
                    prefs = new CapPrefs(webView.getContext());
                }
                if (store == null) {
                    store = CapStore.get(webView.getContext());
                }
            }
        }
    }

    static CapPrefs prefs() {
        return prefs;
    }

    static CapStore store() {
        return store;
    }

    public static boolean isEnabled(WebView webView) {
        try {
            init(webView);
            return prefs.enabled();
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean isHttp(String str) {
        if (str == null) {
            return false;
        }
        String lowerCase = str.toLowerCase();
        if (lowerCase.startsWith("http://") || lowerCase.startsWith("https://")) {
            return CAPTURE_BODIES;
        }
        return false;
    }

    static String hostOf(String str) {
        if (str == null) {
            return "";
        }
        try {
            String host = new URI(str).getHost();
            if (host != null) {
                if (host.length() > 0) {
                    return host;
                }
            }
        } catch (Throwable th) {
        }
        try {
            return new URL(str).getHost();
        } catch (Throwable th2) {
            return "";
        }
    }

    static String pathOf(String str) {
        String str2 = "/";
        if (str == null) {
            return "";
        }
        try {
            URI uri = new URI(str);
            String rawPath = uri.getRawPath();
            if (rawPath == null || rawPath.length() == 0) {
                rawPath = "/";
            }
            String rawQuery = uri.getRawQuery();
            if (rawQuery != null && rawQuery.length() > 0) {
                return rawPath + "?" + rawQuery;
            }
            return rawPath;
        } catch (Throwable th) {
            try {
                URL url = new URL(str);
                String path = url.getPath();
                if (path != null && path.length() != 0) {
                    str2 = path;
                }
                if (url.getQuery() != null) {
                    return str2 + "?" + url.getQuery();
                }
                return str2;
            } catch (Throwable th2) {
                return "";
            }
        }
    }

    private static String headersToText(Map<String, String> map) {
        if (map == null) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            sb2.append(entry.getKey()).append(": ").append(entry.getValue()).append('\n');
        }
        return sb2.toString();
    }

    private static Map<String, String> forwardHeaders(WebResourceRequest webResourceRequest) {
        Map<String, String> requestHeaders;
        HashMap hashMap = new HashMap();
        try {
            requestHeaders = webResourceRequest.getRequestHeaders();
        } catch (Throwable th) {
        }
        if (requestHeaders == null) {
            return hashMap;
        }
        for (String str : FORWARD) {
            for (Map.Entry<String, String> entry : requestHeaders.entrySet()) {
                if (entry.getKey() != null && entry.getKey().equalsIgnoreCase(str)) {
                    hashMap.put(str, entry.getValue());
                }
            }
        }
        return hashMap;
    }

    private static SSLSocketFactory permissiveFactory() {
        try {
            SSLContext sSLContext = SSLContext.getInstance("TLS");
            sSLContext.init(null, new TrustManager[]{new X509TrustManager() { // from class: com.noobjsk.capture.CapHook.2
                @Override // javax.net.ssl.X509TrustManager
                public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str) {
                }

                @Override // javax.net.ssl.X509TrustManager
                public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str) {
                }

                @Override // javax.net.ssl.X509TrustManager
                public X509Certificate[] getAcceptedIssuers() {
                    return new X509Certificate[0];
                }
            }}, new SecureRandom());
            return sSLContext.getSocketFactory();
        } catch (Throwable th) {
            return null;
        }
    }

    public static Object[] sslProbe() {
        String[] strArr = {"https://self-signed.badssl.com/", "https://expired.badssl.com/"};
        StringBuilder sb2 = new StringBuilder();
        for (int i10 = 0; i10 < 2; i10++) {
            String str = strArr[i10];
            String strictProbe = strictProbe(str);
            String looseProbe = looseProbe(str);
            sb2.append(str).append('\n').append("  strict: ").append(strictProbe).append('\n').append("  replay: ").append(looseProbe).append('\n');
            boolean startsWith = strictProbe.startsWith("FAIL");
            boolean startsWith2 = looseProbe.startsWith("OK");
            if (startsWith && startsWith2) {
                return new Object[]{Boolean.TRUE, "bypass PROVEN on " + str + " (strict rejected, replay accepted)\n" + ((Object) sb2)};
            }
        }
        return new Object[]{Boolean.FALSE, "could not prove the bypass: no host where strict failed and replay succeeded. Either the network blocks badssl.com, or this device already trusts those certificates.\n" + ((Object) sb2)};
    }

    private static String strictProbe(String str) {
        Throwable th;
        HttpURLConnection httpURLConnection;
        try {
            httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            try {
                httpURLConnection.setConnectTimeout(4000);
                httpURLConnection.setReadTimeout(4000);
                return "OK " + httpURLConnection.getResponseCode() + " (platform trust ACCEPTED this certificate)";
            } catch (Throwable th2) {
                th = th2;
                try {
                    String str2 = "FAIL " + classify(th);
                    if (httpURLConnection != null) {
                        try {
                            httpURLConnection.disconnect();
                        } catch (Throwable th3) {
                        }
                    }
                    return str2;
                } finally {
                    if (httpURLConnection != null) {
                        try {
                            httpURLConnection.disconnect();
                        } catch (Throwable th4) {
                        }
                    }
                }
            }
        } catch (Throwable th5) {
            th = th5;
            httpURLConnection = null;
        }
    }

    private static String looseProbe(String str) {
        Throwable th;
        HttpURLConnection httpURLConnection;
        try {
            httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            try {
                if (httpURLConnection instanceof HttpsURLConnection) {
                    HttpsURLConnection httpsURLConnection = (HttpsURLConnection) httpURLConnection;
                    httpsURLConnection.setSSLSocketFactory(permissiveFactory());
                    httpsURLConnection.setHostnameVerifier(PERMISSIVE_HOSTS);
                }
                httpURLConnection.setConnectTimeout(4000);
                httpURLConnection.setReadTimeout(4000);
                return "OK " + httpURLConnection.getResponseCode();
            } catch (Throwable th2) {
                th = th2;
                try {
                    String str2 = "FAIL " + classify(th);
                    if (httpURLConnection != null) {
                        try {
                            httpURLConnection.disconnect();
                        } catch (Throwable th3) {
                        }
                    }
                    return str2;
                } finally {
                    if (httpURLConnection != null) {
                        try {
                            httpURLConnection.disconnect();
                        } catch (Throwable th4) {
                        }
                    }
                }
            }
        } catch (Throwable th5) {
            th = th5;
            httpURLConnection = null;
        }
    }

    private static boolean looksTextual(String str) {
        if (str == null) {
            return false;
        }
        String lowerCase = str.toLowerCase();
        if (lowerCase.startsWith("text/") || lowerCase.contains("json") || lowerCase.contains("xml") || lowerCase.contains("javascript") || lowerCase.contains("ecmascript") || lowerCase.contains("x-www-form-urlencoded") || lowerCase.contains("graphql")) {
            return CAPTURE_BODIES;
        }
        return false;
    }

    static String resourceType(boolean z10, String str, String str2) {
        if (z10) {
            return "document";
        }
        String lowerCase = str == null ? "" : str.toLowerCase();
        if (lowerCase.contains("json")) {
            return "xhr";
        }
        if (lowerCase.contains("javascript") || lowerCase.contains("ecmascript")) {
            return "script";
        }
        if (lowerCase.contains("css")) {
            return "stylesheet";
        }
        if (lowerCase.startsWith("image/")) {
            return "image";
        }
        if (lowerCase.startsWith("font/") || lowerCase.contains("woff") || lowerCase.contains("ttf")) {
            return "font";
        }
        if (lowerCase.startsWith("audio/") || lowerCase.startsWith("video/")) {
            return "media";
        }
        if (lowerCase.startsWith("text/html")) {
            return "document";
        }
        String lowerCase2 = str2 != null ? str2.toLowerCase() : "";
        int indexOf = lowerCase2.indexOf(63);
        if (indexOf > 0) {
            lowerCase2 = lowerCase2.substring(0, indexOf);
        }
        if (lowerCase2.endsWith(".js") || lowerCase2.endsWith(".mjs")) {
            return "script";
        }
        if (lowerCase2.endsWith(".css")) {
            return "stylesheet";
        }
        if (lowerCase2.endsWith(".json")) {
            return "xhr";
        }
        if (lowerCase2.endsWith(".png") || lowerCase2.endsWith(".jpg") || lowerCase2.endsWith(".jpeg") || lowerCase2.endsWith(".gif") || lowerCase2.endsWith(".webp") || lowerCase2.endsWith(".svg") || lowerCase2.endsWith(".ico") || lowerCase2.endsWith(".avif")) {
            return "image";
        }
        if (lowerCase2.endsWith(".woff") || lowerCase2.endsWith(".woff2") || lowerCase2.endsWith(".ttf") || lowerCase2.endsWith(".otf")) {
            return "font";
        }
        if (lowerCase2.endsWith(".mp4") || lowerCase2.endsWith(".webm") || lowerCase2.endsWith(".mp3") || lowerCase2.endsWith(".m4a") || lowerCase2.endsWith(".ogg")) {
            return "media";
        }
        if (lowerCase2.endsWith(".html") || lowerCase2.endsWith(".htm")) {
            return "document";
        }
        return "other";
    }

    private static String b64(byte[] bArr) {
        return Base64.encodeToString(bArr, 2);
    }

    public static void injectBridge(WebView webView) {
        if (webView == null) {
            return;
        }
        try {
            init(webView);
            if (prefs.enabled()) {
                Map<WebView, Boolean> map = BRIDGED;
                if (map.containsKey(webView)) {
                    return;
                }
                webView.addJavascriptInterface(new CapBridge(), "NoobCap");
                map.put(webView, Boolean.TRUE);
            }
        } catch (Throwable th) {
        }
    }

    public static void prepare(WebView webView) {
        if (webView == null) {
            return;
        }
        try {
            init(webView);
            injectBridge(webView);
        } catch (Throwable th) {
        }
    }

    public static void armBridge(WebView webView) {
        if (webView == null) {
            return;
        }
        try {
            init(webView);
            if (prefs.enabled()) {
                injectBridge(webView);
                CapBridge.resetState();
                webView.evaluateJavascript(script(webView.getContext()), null);
            }
        } catch (Throwable th) {
        }
    }

    public static void armBridgeAfterLoad(WebView webView) {
        if (webView == null) {
            return;
        }
        try {
            init(webView);
            if (prefs.enabled()) {
                injectBridge(webView);
                webView.evaluateJavascript(script(webView.getContext()), null);
            }
        } catch (Throwable th) {
        }
    }

    public static boolean injectForTest(WebView webView) {
        if (webView == null) {
            return false;
        }
        try {
            init(webView);
            injectBridge(webView);
            CapBridge.resetState();
            webView.evaluateJavascript(script(webView.getContext()), null);
            return CAPTURE_BODIES;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x007c A[Catch: all -> 0x00a0, LOOP:1: B:31:0x0079->B:33:0x007c, LOOP_END, TryCatch #0 {all -> 0x00a0, blocks: (B:30:0x0060, B:33:0x007c, B:35:0x0099), top: B:29:0x0060 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static String script(Context context) {
        InputStream inputStream;
        String str = script;
        if (str != null) {
            return str;
        }
        synchronized (CapHook.class) {
            if (script != null) {
                return script;
            }
            String str2 = null;
            try {
                inputStream = context.getAssets().open("njcap.js");
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(16384);
                    byte[] bArr = new byte[8192];
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
                    String str3 = new String(byteArrayOutputStream.toByteArray(), "UTF-8");
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th) {
                        }
                    }
                    str2 = str3;
                } catch (Throwable th2) {
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th3) {
                        }
                    }
                    if (str2 != null) {
                    }
                    str2 = FALLBACK;
                    script = str2;
                    byte[] bytes = str2.getBytes("UTF-8");
                    CapBridge.scriptLen = bytes.length;
                    byte[] digest = MessageDigest.getInstance("SHA-256").digest(bytes);
                    StringBuilder sb2 = new StringBuilder();
                    while (r1 < 4) {
                    }
                    CapBridge.scriptHash = sb2.toString();
                    return script;
                }
            } catch (Throwable th4) {
                inputStream = null;
            }
            if (str2 != null || str2.length() == 0) {
                str2 = FALLBACK;
            }
            script = str2;
            try {
                byte[] bytes2 = str2.getBytes("UTF-8");
                CapBridge.scriptLen = bytes2.length;
                byte[] digest2 = MessageDigest.getInstance("SHA-256").digest(bytes2);
                StringBuilder sb22 = new StringBuilder();
                for (int i10 = 0; i10 < 4; i10++) {
                    sb22.append(Character.forDigit((digest2[i10] >> 4) & 15, 16));
                    sb22.append(Character.forDigit(digest2[i10] & 15, 16));
                }
                CapBridge.scriptHash = sb22.toString();
            } catch (Throwable th5) {
            }
            return script;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0047 A[Catch: all -> 0x01fe, TRY_ENTER, TryCatch #2 {all -> 0x01fe, blocks: (B:6:0x000a, B:8:0x0011, B:11:0x0015, B:13:0x0021, B:17:0x0029, B:19:0x002f, B:25:0x0047, B:27:0x0064, B:28:0x006a, B:31:0x0082, B:33:0x0088, B:35:0x0090, B:37:0x00c9, B:41:0x00f5, B:43:0x0113, B:44:0x0119, B:46:0x0125, B:48:0x0137, B:51:0x0174, B:53:0x017e, B:61:0x01ca, B:62:0x01e5, B:66:0x01ef, B:71:0x0183, B:74:0x019c, B:76:0x019f, B:78:0x01a4, B:79:0x01b1, B:80:0x0172, B:84:0x00ed, B:40:0x00e1), top: B:5:0x000a, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0082 A[Catch: all -> 0x01fe, TryCatch #2 {all -> 0x01fe, blocks: (B:6:0x000a, B:8:0x0011, B:11:0x0015, B:13:0x0021, B:17:0x0029, B:19:0x002f, B:25:0x0047, B:27:0x0064, B:28:0x006a, B:31:0x0082, B:33:0x0088, B:35:0x0090, B:37:0x00c9, B:41:0x00f5, B:43:0x0113, B:44:0x0119, B:46:0x0125, B:48:0x0137, B:51:0x0174, B:53:0x017e, B:61:0x01ca, B:62:0x01e5, B:66:0x01ef, B:71:0x0183, B:74:0x019c, B:76:0x019f, B:78:0x01a4, B:79:0x01b1, B:80:0x0172, B:84:0x00ed, B:40:0x00e1), top: B:5:0x000a, inners: #1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static WebResourceResponse record(WebView webView, WebResourceRequest webResourceRequest, final String str) {
        final String str2;
        boolean isForMainFrame;
        Object[] objArr;
        if (webView == null || str == null) {
            return null;
        }
        try {
            boolean isHttp = isHttp(str);
            boolean z10 = CAPTURE_BODIES;
            if (!isHttp) {
                CapDrops.hit(1);
                return null;
            }
            init(webView);
            if (!prefs.enabled()) {
                CapDrops.hit(0);
                return null;
            }
            if (webResourceRequest == null || webResourceRequest.getMethod() == null) {
                str2 = "GET";
            } else {
                str2 = webResourceRequest.getMethod().toUpperCase();
            }
            if (webResourceRequest != null) {
                try {
                    isForMainFrame = webResourceRequest.isForMainFrame();
                } catch (Throwable th) {
                }
                if (!isForMainFrame) {
                    CapStore.Entry entry = new CapStore.Entry();
                    entry.ts = System.currentTimeMillis();
                    entry.method = str2;
                    entry.url = str;
                    entry.host = hostOf(str);
                    entry.path = pathOf(str);
                    entry.reqHeaders = headersToText(webResourceRequest != null ? webResourceRequest.getRequestHeaders() : null);
                    entry.status = 0;
                    entry.rtype = "document";
                    entry.reqBodyState = 2;
                    entry.note = "main-frame navigation: metadata only (loaded by WebView); body arrives as a post-render DOM snapshot";
                    store.insert(entry);
                    return null;
                }
                if (!"GET".equals(str2) && !"HEAD".equals(str2)) {
                    CapStore.Entry entry2 = new CapStore.Entry();
                    entry2.ts = System.currentTimeMillis();
                    entry2.method = str2;
                    entry2.url = str;
                    entry2.host = hostOf(str);
                    entry2.path = pathOf(str);
                    entry2.reqHeaders = headersToText(webResourceRequest.getRequestHeaders());
                    entry2.status = 0;
                    entry2.rtype = resourceType(false, null, str);
                    entry2.reqBodyState = 0;
                    entry2.note = "non-GET: body captured if the JS bridge saw it; request not replayed";
                    store.insert(entry2);
                    return null;
                }
                final Map<String, String> forwardHeaders = forwardHeaders(webResourceRequest);
                long currentTimeMillis = System.currentTimeMillis();
                FutureTask futureTask = new FutureTask(new Callable<Object[]>() { // from class: com.noobjsk.capture.CapHook.4
                    @Override // java.util.concurrent.Callable
                    public Object[] call() {
                        return CapHook.doFetch(str, str2, forwardHeaders);
                    }
                });
                POOL.execute(futureTask);
                try {
                    objArr = (Object[]) futureTask.get(2000L, TimeUnit.MILLISECONDS);
                } catch (Throwable th2) {
                    futureTask.cancel(CAPTURE_BODIES);
                    CapDrops.hit(5);
                    objArr = null;
                }
                long currentTimeMillis2 = System.currentTimeMillis() - currentTimeMillis;
                CapStore.Entry entry3 = new CapStore.Entry();
                entry3.ts = currentTimeMillis;
                entry3.method = str2;
                entry3.url = str;
                entry3.host = hostOf(str);
                entry3.path = pathOf(str);
                entry3.reqHeaders = headersToText(webResourceRequest != null ? webResourceRequest.getRequestHeaders() : null);
                entry3.duration = currentTimeMillis2;
                entry3.reqBodyState = 0;
                if (objArr == null) {
                    entry3.status = 0;
                    entry3.rtype = resourceType(false, null, str);
                    entry3.note = "re-fetch timed out or failed; page used its own load";
                    store.insert(entry3);
                    return null;
                }
                int intValue = ((Integer) objArr[0]).intValue();
                String str3 = (String) objArr[1];
                Map<String, String> castMap = castMap(objArr[2]);
                byte[] bArr = (byte[]) objArr[3];
                String str4 = (String) objArr[4];
                String str5 = (String) objArr[5];
                entry3.status = intValue;
                entry3.respHeaders = headersToText(castMap);
                entry3.contentType = str4;
                entry3.mime = str4;
                entry3.rtype = resourceType(false, str4, str);
                entry3.origSize = bArr == null ? 0L : bArr.length;
                entry3.respSrc = 1;
                boolean looksTextual = looksTextual(str4);
                if (bArr == null) {
                    entry3.size = 0L;
                } else if (looksTextual) {
                    int min = Math.min(bArr.length, CapStore.BODY_CAP);
                    entry3.respBody = new String(bArr, 0, min, "UTF-8");
                    entry3.size = min;
                    entry3.truncated = bArr.length > min ? CAPTURE_BODIES : false;
                } else if (bArr.length <= 262144) {
                    entry3.respBody = b64(bArr);
                    entry3.size = bArr.length;
                    entry3.isBinary = CAPTURE_BODIES;
                } else {
                    entry3.size = 0L;
                    entry3.isBinary = CAPTURE_BODIES;
                    entry3.note = "binary body over 256KB: size recorded only";
                    CapDrops.hit(3);
                }
                if (intValue < 200 || intValue >= 300 || bArr == null) {
                    z10 = false;
                }
                if (!z10) {
                    entry3.note = "re-fetch returned " + intValue + "; body not substituted (page used its own load)";
                }
                store.insert(entry3);
                /* Never replace the page's own response with the mirror fetch:
                 * the mirror lacks POST bodies, CORS/preflight context and some
                 * headers, and substituting it broke authenticated sites. */
                return null;
            }
            isForMainFrame = false;
            if (!isForMainFrame) {
            }
        } catch (Throwable th3) {
            CapDrops.hit(4);
            return null;
        }
    }

    public static WebResourceResponse recordLegacy(WebView webView, String str) {
        if (webView == null || str == null) {
            return null;
        }
        try {
            if (!isHttp(str)) {
                CapDrops.hit(1);
                return null;
            }
            init(webView);
            if (!prefs.enabled()) {
                CapDrops.hit(0);
                return null;
            }
            CapStore.Entry entry = new CapStore.Entry();
            entry.ts = System.currentTimeMillis();
            entry.method = "GET";
            entry.url = str;
            entry.host = hostOf(str);
            entry.path = pathOf(str);
            entry.status = 0;
            entry.rtype = resourceType(false, null, str);
            entry.reqBodyState = 2;
            entry.note = "legacy API (<21): metadata only, no substitution";
            store.insert(entry);
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    public static Object[] replay(String str, String str2) {
        return replay(str, str2, null, null, false, null);
    }

    public static Object[] replay(String str, String str2, String str3, String str4, boolean z10) {
        return replay(str, str2, str3, str4, z10, null);
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x00b9 A[Catch: all -> 0x020e, TryCatch #0 {all -> 0x020e, blocks: (B:3:0x0019, B:5:0x001f, B:11:0x004b, B:13:0x0051, B:15:0x0059, B:21:0x0069, B:23:0x00a2, B:25:0x00a9, B:27:0x00af, B:28:0x00b6, B:30:0x00b9, B:34:0x0108, B:35:0x00c4, B:37:0x00dc, B:41:0x00e3, B:45:0x0105, B:49:0x0110, B:51:0x0116, B:53:0x011d, B:55:0x0123, B:58:0x012e, B:60:0x0134, B:63:0x015a, B:66:0x0167, B:68:0x017e, B:70:0x0184, B:73:0x0191, B:74:0x01c7, B:77:0x01d7, B:80:0x01f6, B:83:0x01ff, B:86:0x01f2, B:87:0x01d5, B:90:0x019c, B:92:0x019f, B:96:0x0045), top: B:2:0x0019 }] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0116 A[Catch: all -> 0x020e, TryCatch #0 {all -> 0x020e, blocks: (B:3:0x0019, B:5:0x001f, B:11:0x004b, B:13:0x0051, B:15:0x0059, B:21:0x0069, B:23:0x00a2, B:25:0x00a9, B:27:0x00af, B:28:0x00b6, B:30:0x00b9, B:34:0x0108, B:35:0x00c4, B:37:0x00dc, B:41:0x00e3, B:45:0x0105, B:49:0x0110, B:51:0x0116, B:53:0x011d, B:55:0x0123, B:58:0x012e, B:60:0x0134, B:63:0x015a, B:66:0x0167, B:68:0x017e, B:70:0x0184, B:73:0x0191, B:74:0x01c7, B:77:0x01d7, B:80:0x01f6, B:83:0x01ff, B:86:0x01f2, B:87:0x01d5, B:90:0x019c, B:92:0x019f, B:96:0x0045), top: B:2:0x0019 }] */
    /* JADX WARN: Removed duplicated region for block: B:57:0x012a  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x0134 A[Catch: all -> 0x020e, TryCatch #0 {all -> 0x020e, blocks: (B:3:0x0019, B:5:0x001f, B:11:0x004b, B:13:0x0051, B:15:0x0059, B:21:0x0069, B:23:0x00a2, B:25:0x00a9, B:27:0x00af, B:28:0x00b6, B:30:0x00b9, B:34:0x0108, B:35:0x00c4, B:37:0x00dc, B:41:0x00e3, B:45:0x0105, B:49:0x0110, B:51:0x0116, B:53:0x011d, B:55:0x0123, B:58:0x012e, B:60:0x0134, B:63:0x015a, B:66:0x0167, B:68:0x017e, B:70:0x0184, B:73:0x0191, B:74:0x01c7, B:77:0x01d7, B:80:0x01f6, B:83:0x01ff, B:86:0x01f2, B:87:0x01d5, B:90:0x019c, B:92:0x019f, B:96:0x0045), top: B:2:0x0019 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0167 A[Catch: all -> 0x020e, TryCatch #0 {all -> 0x020e, blocks: (B:3:0x0019, B:5:0x001f, B:11:0x004b, B:13:0x0051, B:15:0x0059, B:21:0x0069, B:23:0x00a2, B:25:0x00a9, B:27:0x00af, B:28:0x00b6, B:30:0x00b9, B:34:0x0108, B:35:0x00c4, B:37:0x00dc, B:41:0x00e3, B:45:0x0105, B:49:0x0110, B:51:0x0116, B:53:0x011d, B:55:0x0123, B:58:0x012e, B:60:0x0134, B:63:0x015a, B:66:0x0167, B:68:0x017e, B:70:0x0184, B:73:0x0191, B:74:0x01c7, B:77:0x01d7, B:80:0x01f6, B:83:0x01ff, B:86:0x01f2, B:87:0x01d5, B:90:0x019c, B:92:0x019f, B:96:0x0045), top: B:2:0x0019 }] */
    /* JADX WARN: Removed duplicated region for block: B:94:0x012c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static Object[] replay(String str, String str2, String str3, String str4, boolean z10, String str5) {
        boolean z11;
        HashMap hashMap;
        Object[] doFetch;
        String str6;
        boolean z12;
        String[] split;
        int i10;
        int i11 = 0;
        try {
            if (!isHttp(str)) {
                return new Object[]{0, 0L, "", "not an http(s) url", null, "", "", Boolean.FALSE};
            }
            String upperCase = str2 == null ? "GET" : str2.toUpperCase();
            if (!"GET".equals(upperCase) && !"HEAD".equals(upperCase) && !"OPTIONS".equals(upperCase)) {
                z11 = false;
                if (z11 && !z10) {
                    return new Object[]{0, 0L, "", "refused: " + upperCase + " is not idempotent - replay needs explicit confirmation", null, "", "", Boolean.FALSE};
                }
                hashMap = new HashMap();
                if (str5 != null && str5.length() > 0) {
                    split = str5.split("\n");
                    i10 = 0;
                    while (i10 < split.length) {
                        String str7 = split[i10];
                        int indexOf = str7.indexOf(58);
                        if (indexOf > 0) {
                            String trim = str7.substring(i11, indexOf).trim();
                            String trim2 = str7.substring(indexOf + 1).trim();
                            if (trim.length() != 0 && trim2.length() != 0 && HOP_HEADERS.indexOf("|" + trim.toLowerCase() + "|") < 0) {
                                hashMap.put(trim, trim2);
                            }
                        }
                        i10++;
                        i11 = 0;
                    }
                }
                if (!hashMap.containsKey("User-Agent")) {
                    hashMap.put("User-Agent", "Mozilla/5.0 (Linux; Android) Noob_JSK-Capture/11");
                }
                if (str4 != null && str4.length() > 0) {
                    hashMap.put("Content-Type", str4);
                }
                doFetch = doFetch(str, upperCase, hashMap, !z11 ? null : str3);
                if (doFetch != null) {
                    Object[] objArr = new Object[8];
                    objArr[0] = 0;
                    objArr[1] = 0L;
                    objArr[2] = "";
                    objArr[3] = "request failed before a response was read";
                    objArr[4] = null;
                    objArr[5] = "";
                    objArr[6] = describeRequest(upperCase, str, hashMap, z11 ? null : str3);
                    objArr[7] = Boolean.FALSE;
                    return objArr;
                }
                int intValue = ((Integer) doFetch[0]).intValue();
                byte[] bArr = (byte[]) doFetch[3];
                String str8 = (String) doFetch[4];
                if (bArr != null && looksTextual(str8)) {
                    int min = Math.min(bArr.length, 2097152);
                    z12 = bArr.length > min ? CAPTURE_BODIES : false;
                    str6 = new String(bArr, 0, min, "UTF-8");
                } else if (bArr != null && bArr.length > 0) {
                    str6 = "[binary " + str8 + ", " + bArr.length + " bytes]";
                    z12 = false;
                } else {
                    str6 = "";
                    z12 = false;
                }
                Object[] objArr2 = new Object[8];
                objArr2[0] = Integer.valueOf(intValue);
                objArr2[1] = Long.valueOf(bArr == null ? 0L : bArr.length);
                objArr2[2] = str6;
                objArr2[3] = "";
                objArr2[4] = castMap(doFetch[2]);
                Object obj = doFetch[1];
                objArr2[5] = obj == null ? "" : String.valueOf(obj);
                objArr2[6] = describeRequest(upperCase, str, hashMap, z11 ? null : str3);
                objArr2[7] = Boolean.valueOf(z12);
                return objArr2;
            }
            z11 = CAPTURE_BODIES;
            if (z11) {
            }
            hashMap = new HashMap();
            if (str5 != null) {
                split = str5.split("\n");
                i10 = 0;
                while (i10 < split.length) {
                }
            }
            if (!hashMap.containsKey("User-Agent")) {
            }
            if (str4 != null) {
                hashMap.put("Content-Type", str4);
            }
            doFetch = doFetch(str, upperCase, hashMap, !z11 ? null : str3);
            if (doFetch != null) {
            }
        } catch (Throwable th) {
            return new Object[]{0, 0L, "", classify(th), null, "", "", Boolean.FALSE};
        }
    }

    private static String describeRequest(String str, String str2, Map<String, String> map, String str3) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str).append(' ').append(str2).append('\n');
        for (Map.Entry<String, String> entry : map.entrySet()) {
            sb2.append(entry.getKey()).append(": ").append(entry.getValue()).append('\n');
        }
        if (str3 != null) {
            sb2.append('\n').append(str3);
        }
        return sb2.toString();
    }

    private static String classify(Throwable th) {
        String simpleName = th.getClass().getSimpleName();
        String message = th.getMessage() == null ? "" : th.getMessage();
        String lowerCase = (simpleName + " " + message).toLowerCase();
        if (lowerCase.indexOf("sslhandshake") >= 0 || lowerCase.indexOf("certificate") >= 0 || lowerCase.indexOf("certpath") >= 0) {
            return "TLS handshake failed (" + simpleName + "): " + message + " - the host's certificate was rejected";
        }
        if (lowerCase.indexOf("unknownhost") >= 0) {
            return "DNS failed (" + simpleName + "): " + message + " - the host did not resolve";
        }
        if (lowerCase.indexOf("cleartext") >= 0) {
            return "blocked by cleartext policy (" + simpleName + "): " + message;
        }
        if (lowerCase.indexOf("sockettimeout") >= 0 || lowerCase.indexOf("timeout") >= 0) {
            return "timed out (" + simpleName + "): " + message;
        }
        if (lowerCase.indexOf("connect") >= 0) {
            return "connection failed (" + simpleName + "): " + message;
        }
        return simpleName + ": " + message;
    }

    private static Map<String, String> castMap(Object obj) {
        return obj instanceof Map ? (Map) obj : new HashMap();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object[] doFetch(String str, String str2, Map<String, String> map) {
        return doFetch(str, str2, map, null);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(35:4|5|(3:7|8|9)|12|13|14|(25:19|20|(1:146)(1:30)|31|32|33|(6:36|37|38|40|41|34)|44|45|(2:134|135)|47|(2:51|(1:55))|56|(4:59|(6:67|68|(4:71|(3:73|74|75)(1:77)|76|69)|78|79|80)|81|57)|89|90|91|92|(1:94)(1:129)|(4:115|116|(2:117|(1:119)(1:125))|122)|(3:97|98|99)|(1:113)|104|(2:108|109)|106)|147|20|(4:22|24|26|28)|146|31|32|33|(1:34)|44|45|(0)|47|(3:49|51|(2:53|55))|56|(1:57)|89|90|91|92|(0)(0)|(0)|(0)|(1:102)|113|104|(0)|106|(2:(0)|(1:144))) */
    /* JADX WARN: Can't wrap try/catch for region: R(39:0|1|2|3|4|5|(3:7|8|9)|12|13|14|(25:19|20|(1:146)(1:30)|31|32|33|(6:36|37|38|40|41|34)|44|45|(2:134|135)|47|(2:51|(1:55))|56|(4:59|(6:67|68|(4:71|(3:73|74|75)(1:77)|76|69)|78|79|80)|81|57)|89|90|91|92|(1:94)(1:129)|(4:115|116|(2:117|(1:119)(1:125))|122)|(3:97|98|99)|(1:113)|104|(2:108|109)|106)|147|20|(4:22|24|26|28)|146|31|32|33|(1:34)|44|45|(0)|47|(3:49|51|(2:53|55))|56|(1:57)|89|90|91|92|(0)(0)|(0)|(0)|(1:102)|113|104|(0)|106|(2:(0)|(1:144))) */
    /* JADX WARN: Code restructure failed: missing block: B:131:0x01a1, code lost:
    
        r6 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:140:0x006a, code lost:
    
        if (r5 != false) goto L36;
     */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x006c, code lost:
    
        r2 = "POST";
     */
    /* JADX WARN: Code restructure failed: missing block: B:143:0x006d, code lost:
    
        r11.setRequestMethod(r2);
     */
    /* JADX WARN: Removed duplicated region for block: B:102:0x01aa A[Catch: all -> 0x01d1, TRY_ENTER, TryCatch #3 {all -> 0x01d1, blocks: (B:5:0x000d, B:7:0x0011, B:13:0x0024, B:16:0x0032, B:19:0x0039, B:22:0x0044, B:24:0x004a, B:26:0x0052, B:28:0x005a, B:33:0x0072, B:34:0x0081, B:36:0x0087, B:47:0x00bd, B:49:0x00cc, B:51:0x00d4, B:53:0x00ee, B:55:0x00fe, B:56:0x0102, B:57:0x0113, B:59:0x0119, B:62:0x0126, B:65:0x012e, B:68:0x0135, B:69:0x013e, B:71:0x0144, B:74:0x0153, B:79:0x0159, B:90:0x0167, B:102:0x01aa, B:104:0x01b2), top: B:4:0x000d }] */
    /* JADX WARN: Removed duplicated region for block: B:108:0x01cb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:115:0x0179 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:129:0x0173 A[Catch: all -> 0x01a0, TRY_LEAVE, TryCatch #0 {all -> 0x01a0, blocks: (B:94:0x016e, B:129:0x0173), top: B:92:0x016c }] */
    /* JADX WARN: Removed duplicated region for block: B:134:0x00a3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0087 A[Catch: all -> 0x01d1, TRY_LEAVE, TryCatch #3 {all -> 0x01d1, blocks: (B:5:0x000d, B:7:0x0011, B:13:0x0024, B:16:0x0032, B:19:0x0039, B:22:0x0044, B:24:0x004a, B:26:0x0052, B:28:0x005a, B:33:0x0072, B:34:0x0081, B:36:0x0087, B:47:0x00bd, B:49:0x00cc, B:51:0x00d4, B:53:0x00ee, B:55:0x00fe, B:56:0x0102, B:57:0x0113, B:59:0x0119, B:62:0x0126, B:65:0x012e, B:68:0x0135, B:69:0x013e, B:71:0x0144, B:74:0x0153, B:79:0x0159, B:90:0x0167, B:102:0x01aa, B:104:0x01b2), top: B:4:0x000d }] */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0119 A[Catch: all -> 0x01d1, TryCatch #3 {all -> 0x01d1, blocks: (B:5:0x000d, B:7:0x0011, B:13:0x0024, B:16:0x0032, B:19:0x0039, B:22:0x0044, B:24:0x004a, B:26:0x0052, B:28:0x005a, B:33:0x0072, B:34:0x0081, B:36:0x0087, B:47:0x00bd, B:49:0x00cc, B:51:0x00d4, B:53:0x00ee, B:55:0x00fe, B:56:0x0102, B:57:0x0113, B:59:0x0119, B:62:0x0126, B:65:0x012e, B:68:0x0135, B:69:0x013e, B:71:0x0144, B:74:0x0153, B:79:0x0159, B:90:0x0167, B:102:0x01aa, B:104:0x01b2), top: B:4:0x000d }] */
    /* JADX WARN: Removed duplicated region for block: B:94:0x016e A[Catch: all -> 0x01a0, TRY_ENTER, TryCatch #0 {all -> 0x01a0, blocks: (B:94:0x016e, B:129:0x0173), top: B:92:0x016c }] */
    /* JADX WARN: Removed duplicated region for block: B:97:0x019a A[Catch: all -> 0x019e, TRY_ENTER, TryCatch #10 {all -> 0x019e, blocks: (B:97:0x019a, B:128:0x01a4), top: B:92:0x016c }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Object[] doFetch(String str, String str2, Map<String, String> map, String str3) {
        HttpURLConnection httpURLConnection;
        String str4;
        boolean z10;
        String str5;
        String contentType;
        InputStream inputStream;
        List<String> value;
        int indexOf;
        int indexOf2;
        int indexOf3;
        try {
            httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            try {
                if (httpURLConnection instanceof HttpsURLConnection) {
                    HttpsURLConnection httpsURLConnection = (HttpsURLConnection) httpURLConnection;
                    try {
                        httpsURLConnection.setSSLSocketFactory(permissiveFactory());
                        httpsURLConnection.setHostnameVerifier(PERMISSIVE_HOSTS);
                    } catch (Throwable th) {
                    }
                }
                httpURLConnection.setConnectTimeout(3500);
                httpURLConnection.setReadTimeout(3500);
                httpURLConnection.setInstanceFollowRedirects(CAPTURE_BODIES);
                String str6 = "GET";
                if (str2 != null && str2.length() != 0) {
                    str4 = str2.toUpperCase();
                    z10 = (str3 == null && ("POST".equals(str4) || "PUT".equals(str4) || "PATCH".equals(str4) || "DELETE".equals(str4))) ? CAPTURE_BODIES : false;
                    httpURLConnection.setRequestMethod(str4);
                    httpURLConnection.setRequestProperty("Accept-Encoding", "identity");
                    for (Map.Entry<String, String> entry : map.entrySet()) {
                        try {
                            httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
                        } catch (Throwable th2) {
                        }
                    }
                    str5 = "UTF-8";
                    if (z10) {
                        try {
                            byte[] bytes = str3.getBytes("UTF-8");
                            httpURLConnection.setDoOutput(CAPTURE_BODIES);
                            httpURLConnection.setFixedLengthStreamingMode(bytes.length);
                            OutputStream outputStream = httpURLConnection.getOutputStream();
                            outputStream.write(bytes);
                            outputStream.flush();
                            outputStream.close();
                        } catch (Throwable th3) {
                        }
                    }
                    int responseCode = httpURLConnection.getResponseCode();
                    String responseMessage = httpURLConnection.getResponseMessage();
                    contentType = httpURLConnection.getContentType();
                    if (contentType != null && (indexOf = contentType.indexOf(59)) > 0) {
                        String substring = contentType.substring(indexOf + 1);
                        contentType = contentType.substring(0, indexOf).trim();
                        indexOf2 = substring.toLowerCase().indexOf("charset=");
                        if (indexOf2 >= 0 && (indexOf3 = (str5 = substring.substring(indexOf2 + 8).trim()).indexOf(59)) > 0) {
                            str5 = str5.substring(0, indexOf3);
                        }
                    }
                    HashMap hashMap = new HashMap();
                    for (Map.Entry<String, List<String>> entry2 : httpURLConnection.getHeaderFields().entrySet()) {
                        if (entry2.getKey() != null && (value = entry2.getValue()) != null && !value.isEmpty()) {
                            StringBuilder sb2 = new StringBuilder();
                            Iterator<String> it = value.iterator();
                            while (it.hasNext()) {
                                sb2.append(it.next());
                                if (it.hasNext()) {
                                    sb2.append(", ");
                                }
                            }
                            hashMap.put(entry2.getKey(), sb2.toString());
                        }
                    }
                    byte[] bArr = new byte[0];
                    inputStream = responseCode < 400 ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream();
                    if (inputStream != null) {
                        try {
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(8192);
                            byte[] bArr2 = new byte[8192];
                            int i10 = 0;
                            do {
                                int read = inputStream.read(bArr2);
                                if (read <= 0) {
                                    break;
                                }
                                byteArrayOutputStream.write(bArr2, 0, read);
                                i10 += read;
                            } while (i10 <= 6291456);
                            bArr = byteArrayOutputStream.toByteArray();
                        } catch (Throwable th4) {
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            if (contentType != null) {
                            }
                            contentType = "application/octet-stream";
                            Object[] objArr = {Integer.valueOf(responseCode), responseMessage, hashMap, bArr, contentType, str5};
                            if (httpURLConnection != null) {
                            }
                            return objArr;
                        }
                    }
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    if (contentType != null || contentType.length() == 0) {
                        contentType = "application/octet-stream";
                    }
                    Object[] objArr2 = {Integer.valueOf(responseCode), responseMessage, hashMap, bArr, contentType, str5};
                    if (httpURLConnection != null) {
                        try {
                            httpURLConnection.disconnect();
                        } catch (Throwable th5) {
                        }
                    }
                    return objArr2;
                }
                str4 = "GET";
                if (str3 == null) {
                }
                httpURLConnection.setRequestMethod(str4);
                httpURLConnection.setRequestProperty("Accept-Encoding", "identity");
                while (r12.hasNext()) {
                }
                str5 = "UTF-8";
                if (z10) {
                }
                int responseCode2 = httpURLConnection.getResponseCode();
                String responseMessage2 = httpURLConnection.getResponseMessage();
                contentType = httpURLConnection.getContentType();
                if (contentType != null) {
                    String substring2 = contentType.substring(indexOf + 1);
                    contentType = contentType.substring(0, indexOf).trim();
                    indexOf2 = substring2.toLowerCase().indexOf("charset=");
                    if (indexOf2 >= 0) {
                        str5 = str5.substring(0, indexOf3);
                    }
                }
                HashMap hashMap2 = new HashMap();
                while (r5.hasNext()) {
                }
                byte[] bArr3 = new byte[0];
                if (responseCode2 < 400) {
                }
                if (inputStream != null) {
                }
                if (inputStream != null) {
                }
                if (contentType != null) {
                }
                contentType = "application/octet-stream";
                Object[] objArr22 = {Integer.valueOf(responseCode2), responseMessage2, hashMap2, bArr3, contentType, str5};
                if (httpURLConnection != null) {
                }
                return objArr22;
            } catch (Throwable th6) {
                if (httpURLConnection != null) {
                    try {
                        httpURLConnection.disconnect();
                    } catch (Throwable th7) {
                    }
                }
                return null;
            }
        } catch (Throwable th8) {
            httpURLConnection = null;
        }
    }
}
