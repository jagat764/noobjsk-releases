package com.noobjsk.capture;

import android.text.TextUtils;
import android.webkit.JavascriptInterface;

/* loaded from: classes.dex */
public final class CapBridge {
    private static final int MAX_BODY = 262144;
    private static final int MAX_WS = 65536;
    public static final String VERSION = "12";
    public static volatile int calls;
    public static volatile boolean installed;
    public static volatile String lastCall;
    public static volatile String lastError;
    public static volatile String lastNote;
    public static volatile int reinjected;
    public static volatile String scriptHash;
    public static volatile String scriptInst;
    public static volatile int scriptLen;
    public static volatile String scriptVer;

    private static String clip(String str, int i10) {
        return str == null ? "" : str.length() > i10 ? str.substring(0, i10) : str;
    }

    private static boolean http(String str) {
        return str != null && (str.startsWith("http://") || str.startsWith("https://"));
    }

    @JavascriptInterface
    public String req(String str, String str2, String str3, String str4) {
        try {
            if (!http(str2)) {
                return "bad-url";
            }
            CapStore store = CapHook.store();
            if (store == null) {
                return "no-store";
            }
            if (TextUtils.isEmpty(str4)) {
                str4 = "text";
            }
            String str5 = str4;
            int attachRequestBody2 = store.attachRequestBody2(str, str2, clip(str3, MAX_BODY), "base64".equals(str5), str5);
            return attachRequestBody2 == 1 ? "stored" : attachRequestBody2 == 2 ? "parked" : "no-row";
        } catch (Throwable th) {
            return "err:" + th.getClass().getSimpleName();
        }
    }

    @JavascriptInterface
    public String req(String str, String str2, String str3) {
        return req(str, str2, str3, "text");
    }

    @JavascriptInterface
    public void resp(String str, String str2, int i10, String str3, String str4, String str5) {
        CapStore store;
        try {
            if (http(str2) && (store = CapHook.store()) != null) {
                store.attachResponse(str, str2, i10, clip(str3, 32768), clip(str4, MAX_BODY), "base64".equals(str5));
            }
        } catch (Throwable th) {
        }
    }

    @JavascriptInterface
    public void doc(String str, String str2) {
        CapStore store;
        try {
            if (http(str) && (store = CapHook.store()) != null) {
                store.attachDom(str, clip(str2, MAX_BODY));
            }
        } catch (Throwable th) {
        }
    }

    @JavascriptInterface
    public void ws(String str, String str2, int i10) {
        CapStore store;
        if (str == null) {
            return;
        }
        try {
            if (str.length() == 0 || (store = CapHook.store()) == null) {
                return;
            }
            store.insertWebSocket(str, clip(str2, MAX_WS), i10, System.currentTimeMillis());
        } catch (Throwable th) {
        }
    }

    @JavascriptInterface
    public String v() {
        return VERSION;
    }

    @JavascriptInterface
    public void err(String str, String str2) {
        String str3;
        try {
            StringBuilder sb2 = new StringBuilder();
            if (str == null) {
                str = "unknown";
            }
            StringBuilder append = sb2.append(str);
            if (str2 != null && !"0".equals(str2)) {
                str3 = " @line " + str2;
                lastError = append.append(str3).toString();
                lastCall = "err(" + lastError + ")";
            }
            str3 = "";
            lastError = append.append(str3).toString();
            lastCall = "err(" + lastError + ")";
        } catch (Throwable th) {
        }
    }

    @JavascriptInterface
    public void beat(String str) {
        if (str == null) {
            str = "?";
        }
        try {
            lastCall = str;
            calls++;
        } catch (Throwable th) {
        }
    }

    @JavascriptInterface
    public void note(String str) {
        if (str == null) {
            str = "";
        }
        try {
            lastNote = str;
        } catch (Throwable th) {
        }
    }

    @JavascriptInterface
    public void ready() {
        try {
            installed = true;
        } catch (Throwable th) {
        }
    }

    @JavascriptInterface
    public void reinst(int i10) {
        try {
            reinjected = i10;
        } catch (Throwable th) {
        }
    }

    public static void resetState() {
        lastError = null;
        installed = false;
        lastCall = null;
        calls = 0;
        lastNote = null;
        reinjected = 0;
    }
}
