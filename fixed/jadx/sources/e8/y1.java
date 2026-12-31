package e8;

import android.content.Context;
import android.webkit.GeolocationPermissions;
import java.util.Arrays;

/* loaded from: classes.dex */
public class y1 implements z0.a {
    public final y0 a;
    public final GeolocationPermissions.Callback b;
    public final String c;
    public final boolean d;
    public final String e;

    public y1(y0 y0Var, GeolocationPermissions.Callback callback, String str, boolean z10, String str2) {
        this.a = y0Var;
        this.b = callback;
        this.c = str;
        this.d = z10;
        this.e = str2;
    }

    @Override // e8.z0.a
    public void a(String[] strArr, boolean z10) {
        try {
            Context context = this.a.f4896c.b();
            boolean granted = g6.f.g(context, "android.permission.ACCESS_FINE_LOCATION")
                    || g6.f.g(context, "android.permission.ACCESS_COARSE_LOCATION");
            if (this.d) {
                this.a.S(this.e, granted ? 1 : 2);
            }
            this.b.invoke(this.c, granted, this.d);
        } catch (Throwable ignored) {
        }
    }
}
