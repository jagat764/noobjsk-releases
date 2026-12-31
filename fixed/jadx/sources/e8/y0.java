package e8;

import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Build;
import android.view.View;
import android.webkit.GeolocationPermissions;
import android.webkit.PermissionRequest;
import e8.z0;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import w5.k;

/* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
/* loaded from: classes.dex */
public class y0 extends p4.a {

    /* renamed from: a, reason: collision with root package name */
    public final ca.d f4894a;

    /* renamed from: b, reason: collision with root package name */
    public final w9.l f4895b;

    /* renamed from: c, reason: collision with root package name */
    public final z0 f4896c;

    public y0(ca.d dVar, w9.l lVar, z0 z0Var) {
        this.f4894a = dVar;
        this.f4895b = lVar;
        this.f4896c = z0Var;
    }

    public static /* synthetic */ void G(Set set, PermissionRequest permissionRequest, String[] strArr, boolean z10) {
        HashSet hashSet = new HashSet(Arrays.asList(strArr));
        if (!hashSet.contains("android.permission.RECORD_AUDIO") && !hashSet.contains("android.permission.MODIFY_AUDIO_SETTINGS")) {
            set.remove("android.webkit.resource.AUDIO_CAPTURE");
        }
        if (!hashSet.contains("android.permission.CAMERA")) {
            set.remove("android.webkit.resource.VIDEO_CAPTURE");
        }
        if (set.isEmpty()) {
            permissionRequest.deny();
        } else {
            permissionRequest.grant((String[]) set.toArray(new String[0]));
        }
    }

    public static /* synthetic */ void H(y0 y0Var, GeolocationPermissions.Callback callback, String str, String str2, View view, k.p pVar) {
        y0Var.getClass();
        callback.invoke(str, false, pVar.f12469b);
        if (pVar.f12469b) {
            y0Var.S(str2, 2);
        }
    }

    public static /* synthetic */ void I(y0 y0Var, GeolocationPermissions.Callback callback, String str, String str2, View view, k.p pVar) {
        y0Var.getClass();
        y0Var.T(callback, str, str2, pVar.f12469b);
    }

    public static /* synthetic */ void J(y0 y0Var, String str, String[] strArr, boolean z10) {
        y0Var.getClass();
        if (strArr.length > 0) {
            g6.n.s(y0Var.f4896c.b(), y0Var.f4896c.b().getString(x7.u.Fc, str));
        }
    }

    public static /* synthetic */ void L(y0 y0Var, String str, Set set, Set set2, PermissionRequest permissionRequest, String[] strArr, boolean z10) {
        if (z10) {
            ba.a i10 = y0Var.f4894a.i(str);
            i10.S(true);
            HashSet hashSet = new HashSet(Arrays.asList(strArr));
            if (set.contains("android.webkit.resource.AUDIO_CAPTURE")) {
                i10.b0(hashSet.contains("android.webkit.resource.AUDIO_CAPTURE") ? 1 : 2);
            }
            if (set.contains("android.webkit.resource.VIDEO_CAPTURE")) {
                i10.N(hashSet.contains("android.webkit.resource.VIDEO_CAPTURE") ? 1 : 2);
            }
            if (!i10.r()) {
                y0Var.f4894a.g(str, i10);
            }
        } else {
            y0Var.getClass();
        }
        set2.addAll(Arrays.asList(strArr));
        y0Var.R(permissionRequest, set2);
    }

    public final int M(String str) {
        boolean i10 = this.f4895b.g2().i();
        ba.b e10 = this.f4894a.e(str);
        return (str == null || str.isEmpty() || e10 == null || !e10.s() || e10.a() == 0) ? i10 ? 3 : 2 : e10.a();
    }

    public final int N(String str) {
        boolean u10 = this.f4895b.g2().u();
        ba.b e10 = this.f4894a.e(str);
        return (str == null || str.isEmpty() || e10 == null || !e10.s() || e10.f() == 0) ? u10 ? 3 : 2 : e10.f();
    }

    public final int O(String str) {
        boolean v10 = this.f4895b.g2().v();
        ba.b e10 = this.f4894a.e(str);
        return (str == null || str.isEmpty() || e10 == null || !e10.s() || e10.g() == 0) ? v10 ? 3 : 2 : e10.g();
    }

    public final Set P(String[] strArr) {
        HashSet hashSet = new HashSet();
        for (String str : strArr) {
            if ("android.webkit.resource.AUDIO_CAPTURE".equals(str)) {
                hashSet.add("android.permission.RECORD_AUDIO");
                hashSet.add("android.permission.MODIFY_AUDIO_SETTINGS");
            } else if ("android.webkit.resource.VIDEO_CAPTURE".equals(str)) {
                hashSet.add("android.permission.CAMERA");
            }
        }
        return hashSet;
    }

    public final void Q(final String str) {
        this.f4896c.c(new String[]{"android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"}, new z0.a() { // from class: e8.x0
            @Override // e8.z0.a
            public final void a(String[] strArr, boolean z10) {
                y0.J(y0.this, str, strArr, z10);
            }
        });
    }

    public final void R(final PermissionRequest permissionRequest, final Set set) {
        if (Build.VERSION.SDK_INT < 21 || permissionRequest == null) {
            return;
        }
        if (set == null || set.isEmpty()) {
            permissionRequest.deny();
            return;
        }
        String[] strArr = (String[]) P((String[]) set.toArray(new String[0])).toArray(new String[0]);
        if (strArr.length == 0) {
            permissionRequest.grant((String[]) set.toArray(new String[0]));
        } else {
            this.f4896c.c(strArr, new z0.a() { // from class: e8.w0
                @Override // e8.z0.a
                public final void a(String[] strArr2, boolean z10) {
                    y0.G(set, permissionRequest, strArr2, z10);
                }
            });
        }
    }

    public final void S(String str, int i10) {
        String a10 = kb.c.a(str);
        if (a10 == null || a10.isEmpty()) {
            return;
        }
        ba.a i11 = this.f4894a.i(a10);
        if (i11.s() && i11.f() == i10) {
            return;
        }
        i11.S(true);
        i11.a0(i10);
        this.f4894a.g(a10, i11);
    }

    /**
     * Grant a WebView geolocation request only after the app holds an Android
     * runtime location permission. WebView's GeolocationService reads from
     * LocationManager using this app's OS permissions; invoking the callback
     * with allow=true before the runtime grant produced a permanent
     * PERMISSION_DENIED / position unavailable on first use.
     */
    public final void T(final GeolocationPermissions.Callback callback, final String str, final String str2, final boolean z10) {
        try {
            Context context = this.f4896c.b();
            if (g6.f.g(context, "android.permission.ACCESS_FINE_LOCATION")
                    || g6.f.g(context, "android.permission.ACCESS_COARSE_LOCATION")) {
                callback.invoke(str, true, z10);
                return;
            }
            this.f4896c.c(new String[]{"android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"},
                    new y1(this, callback, str, z10, str2));
        } catch (Throwable ignored) {
        }
    }

    @Override // p4.a
    public boolean h(final String str, final GeolocationPermissions.Callback callback) {
        int N;
        final String e10 = i6.i0.f7006a.e(str);
        if (e10 == null || e10.isEmpty() || (N = N(e10)) == 2) {
            callback.invoke(str, false, false);
            return true;
        }
        if (N != 1) {
            w5.k.l(this.f4896c.b()).d0(x7.u.f13380z7).J(this.f4896c.b().getString(x7.u.Gc, e10)).w(x7.u.Ma, false).T(new DialogInterface.OnCancelListener() { // from class: e8.s0
                @Override // android.content.DialogInterface.OnCancelListener
                public final void onCancel(DialogInterface dialogInterface) {
                    callback.invoke(str, false, false);
                }
            }).V(x7.u.f13101f, new k.m() { // from class: e8.t0
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    y0.I(y0.this, callback, str, e10, view, pVar);
                }
            }).P(x7.u.f13372z, new k.m() { // from class: e8.u0
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    y0.H(y0.this, callback, str, e10, view, pVar);
                }
            }).f0();
            return true;
        }
        T(callback, str, e10, true);
        return true;
    }

    @Override // p4.a
    public void o(t4.b bVar, String str, Bitmap bitmap) {
        if (str != null && str.startsWith("http") && this.f4895b.g2().F()) {
            s4.b.g(bVar, "javascript:(function(){var a=window;try{delete a.RTCPeerConnection,delete a.webkitRTCPeerConnection,delete a.mozRTCPeerConnection}catch(b){}})();");
        }
    }

    @Override // p4.a
    public boolean p(final PermissionRequest permissionRequest) {
        String[] resources;
        Uri origin;
        String str;
        if (Build.VERSION.SDK_INT < 21 || permissionRequest == null) {
            return false;
        }
        resources = permissionRequest.getResources();
        if (resources == null || resources.length == 0) {
            permissionRequest.deny();
            return true;
        }
        final HashSet hashSet = new HashSet();
        final HashSet hashSet2 = new HashSet();
        origin = permissionRequest.getOrigin();
        if (origin == null || origin.getHost() == null || origin.getHost().isEmpty()) {
            str = "";
        } else if (origin.getPort() == -1) {
            str = origin.getHost();
        } else {
            str = origin.getHost() + ":" + origin.getPort();
        }
        final String str2 = str;
        for (String str3 : resources) {
            if ("android.webkit.resource.PROTECTED_MEDIA_ID".equals(str3)) {
                hashSet.add(str3);
            } else if ("android.webkit.resource.AUDIO_CAPTURE".equals(str3)) {
                int O = O(str2);
                if (O == 1) {
                    hashSet.add(str3);
                } else if (O == 3) {
                    hashSet2.add(str3);
                }
            } else if ("android.webkit.resource.VIDEO_CAPTURE".equals(str3)) {
                int M = M(str2);
                if (M == 1) {
                    hashSet.add(str3);
                } else if (M == 3) {
                    hashSet2.add(str3);
                }
            }
        }
        if (hashSet.isEmpty() && hashSet2.isEmpty()) {
            permissionRequest.deny();
            return true;
        }
        if (hashSet2.isEmpty()) {
            R(permissionRequest, hashSet);
            return true;
        }
        this.f4896c.a(str2, (String[]) hashSet2.toArray(new String[0]), new z0.a() { // from class: e8.v0
            @Override // e8.z0.a
            public final void a(String[] strArr, boolean z10) {
                y0.L(y0.this, str2, hashSet2, hashSet, permissionRequest, strArr, z10);
            }
        });
        return true;
    }
}
