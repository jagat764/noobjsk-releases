package mark.via;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.h0;
import androidx.fragment.app.q;
import androidx.lifecycle.Lifecycle;
import c8.s6;
import com.noobjsk.capture.CapInit;
import g5.c;
import g6.i;
import g7.a;
import java.util.List;
import java.util.concurrent.Callable;
import k8.r;
import mark.via.Shell;
import mark.via.common.SoftInputAssistObserver;
import r9.f;
import r9.j;
import s8.b;
import w.d;
import w9.e;
import w9.l;
import w9.n;
import x.k0;
import x.r;
import x6.o;
import x7.c0;
import x7.g0;
import x7.v;
import y8.h;
import z8.l0;
import z8.l3;
import z8.t1;

/* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
/* loaded from: classes.dex */
public class Shell extends q implements h0 {
    public l I;
    public b J;
    public SoftInputAssistObserver K;
    public Context L = null;
    public boolean M;

    public static /* synthetic */ List S(Shell shell) {
        shell.getClass();
        return new j(f.f10725a, "default:production.5ae8018a613c7b4ef6297b23aaf7d5d18d16cac9a6636ae20d378aa2", new e(shell, "features"), shell.getFilesDir().getAbsolutePath()).a();
    }

    public static /* synthetic */ void T(Shell shell, d dVar) {
        shell.getClass();
        Object obj = dVar.f12339b;
        if (obj == null) {
            h.h(shell, (h.a) dVar.f12338a);
        } else {
            h.w(shell, (h.a) dVar.f12338a, ((c) obj).f());
        }
    }

    public static /* synthetic */ d U(Shell shell, h.a aVar) {
        shell.getClass();
        return new d(aVar, aVar.i() ? h.n(shell, aVar) : null);
    }

    public static /* synthetic */ void V(Shell shell) {
        shell.getClass();
        r8.d.f(shell);
    }

    public static /* synthetic */ void X(View view) {
        k0 y10 = r.y(view);
        l0.k((y10 == null || y10.e() == null) ? false : true);
    }

    public static /* synthetic */ void Y(Shell shell, View view) {
        shell.getClass();
        if (!view.isAttachedToWindow() || shell.isFinishing()) {
            return;
        }
        shell.getWindowManager().updateViewLayout(view, shell.getWindow().getAttributes());
    }

    public static /* synthetic */ Boolean Z(Shell shell) {
        shell.J.b().i();
        return Boolean.valueOf(shell.J.b().f());
    }

    public static /* synthetic */ void a0(Shell shell, Boolean bool) {
        shell.getClass();
        if (bool.booleanValue()) {
            shell.J.e();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j0(boolean z10) {
        for (androidx.lifecycle.h hVar : L().A0()) {
            if (hVar instanceof o8.d) {
                ((o8.d) hVar).a(z10);
            }
        }
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    public void attachBaseContext(Context context) {
        this.L = context;
        String I0 = pa.r.j().I0();
        if (TextUtils.isEmpty(I0)) {
            super.attachBaseContext(context);
            return;
        }
        Configuration configuration = new Configuration(context.getResources().getConfiguration());
        configuration.uiMode &= -49;
        t1.p(context, configuration, I0);
        t1.l(configuration);
        super.attachBaseContext(context.createConfigurationContext(configuration));
    }

    public void c0() {
        ((autodispose2.r) o.g(new Callable() { // from class: x7.z
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return y8.h.k();
            }
        }).i(new a7.f() { // from class: x7.a0
            @Override // a7.f
            public final Object apply(Object obj) {
                return Shell.U(Shell.this, (h.a) obj);
            }
        }).l(a.c()).j(w6.b.b()).m(u8.b.a(this))).a(new a7.e() { // from class: x7.b0
            @Override // a7.e
            public final void accept(Object obj) {
                Shell.T(Shell.this, (w.d) obj);
            }
        }, new c0());
    }

    public final void d0() {
        ((autodispose2.r) o.g(new Callable() { // from class: x7.k0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return Shell.S(Shell.this);
            }
        }).l(a.c()).j(w6.b.b()).m(u8.b.b(this, Lifecycle.Event.ON_DESTROY))).a(new a7.e() { // from class: x7.l0
            @Override // a7.e
            public final void accept(Object obj) {
                r9.k.q().t(new r9.i((List) obj));
            }
        }, new g0());
    }

    @Override // n.d, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        s6 e02 = e0();
        return (e02 == null || !e02.o1()) ? super.dispatchKeyEvent(keyEvent) : e02.d8(keyEvent) || super.dispatchKeyEvent(keyEvent);
    }

    public s6 e0() {
        Fragment n02 = L().n0(s6.class.getName());
        if (n02 instanceof s6) {
            return (s6) n02;
        }
        return null;
    }

    public Context f0() {
        Context context = this.L;
        return context == null ? this : context;
    }

    public void g0() {
        h0();
        if (pa.r.o().f()) {
            i.j(this, ra.h.class, ra.h.a3(1), null);
        } else {
            i.j(this, s6.class, null, s6.class.getName());
        }
    }

    public final void h0() {
        d0();
        z8.f.f(this);
    }

    @Override // androidx.fragment.app.h0
    public void k(FragmentManager fragmentManager, Fragment fragment) {
        for (androidx.lifecycle.h hVar : L().A0()) {
            if (hVar instanceof o8.c) {
                ((o8.c) hVar).m(fragmentManager, fragment);
            }
        }
    }

    public void k0(boolean z10) {
        SoftInputAssistObserver softInputAssistObserver = this.K;
        if (softInputAssistObserver == null) {
            return;
        }
        softInputAssistObserver.j(l3.f13851a || z10);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.activity.ComponentActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        pc.a.a("BrowserApp::onConfigurationChanged, check shouldNightMode2Change", new Object[0]);
        super.onConfigurationChanged(configuration);
        if (this.I.m0(g6.q.a(this))) {
            boolean d10 = this.I.d();
            setTheme(d10 ? v.f13385a : v.f13386b);
            for (Fragment fragment : L().A0()) {
                if (fragment != 0 && !fragment.h1() && (fragment instanceof o8.b)) {
                    ((o8.b) fragment).b0(d10);
                }
            }
            pc.a.a("BrowserApp::shouldNightModeChange, setTheme. night: %s", Boolean.valueOf(d10));
        }
    }

    @Override // androidx.fragment.app.q, androidx.activity.ComponentActivity, n.d, android.app.Activity
    public void onCreate(Bundle bundle) {
        CapInit.start(this);
        CapLocationFix.migrate(this);
        long elapsedRealtime = SystemClock.elapsedRealtime();
        pc.a.a("Shell::onCreate", new Object[0]);
        pa.r.a(this).v(this);
        this.I.m0(g6.q.a(this));
        setTheme(this.I.d() ? v.f13385a : v.f13386b);
        l3.m(this);
        super.onCreate(bundle);
        if (Build.VERSION.SDK_INT >= 28) {
            getWindow().getAttributes().layoutInDisplayCutoutMode = 1;
        }
        final FrameLayout a10 = i.a(this);
        setContentView(a10);
        L().l(this);
        ((autodispose2.r) o.g(new Callable() { // from class: x7.e0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return Shell.Z(Shell.this);
            }
        }).l(a.c()).j(w6.b.b()).m(u8.b.a(this))).a(new a7.e() { // from class: x7.f0
            @Override // a7.e
            public final void accept(Object obj) {
                Shell.a0(Shell.this, (Boolean) obj);
            }
        }, new g0());
        if (bundle == null) {
            if (n.e().l() || n.e().k()) {
                z8.h.b(new Runnable() { // from class: x7.h0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Shell.V(Shell.this);
                    }
                });
            }
            if (this.I.A2() >= 1) {
                g0();
            } else {
                i.j(this, y7.c.class, null, null);
            }
        } else {
            h0();
        }
        SoftInputAssistObserver softInputAssistObserver = new SoftInputAssistObserver(this);
        this.K = softInputAssistObserver;
        softInputAssistObserver.j(l3.f13851a || this.I.K1());
        this.K.i(new r.a() { // from class: x7.i0
            @Override // k8.r.a
            public final void a(boolean z10) {
                Shell.this.j0(z10);
            }
        });
        i0().a(this.K);
        pa.q.a(this);
        a10.post(new Runnable() { // from class: x7.j0
            @Override // java.lang.Runnable
            public final void run() {
                Shell.X(a10);
            }
        });
        pc.a.a("Shell::onCreate, cost time: %d", Long.valueOf(SystemClock.elapsedRealtime() - elapsedRealtime));
    }

    @Override // androidx.fragment.app.q, android.app.Activity
    public void onDestroy() {
        L().o1(this);
        super.onDestroy();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (intent == null) {
            return;
        }
        for (androidx.lifecycle.h hVar : L().A0()) {
            if ((hVar instanceof o8.e) && ((o8.e) hVar).a0(intent)) {
                return;
            }
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z10) {
        super.onWindowFocusChanged(z10);
        if (z10 && !this.M) {
            this.M = true;
            final View decorView = getWindow().getDecorView();
            decorView.post(new Runnable() { // from class: x7.d0
                @Override // java.lang.Runnable
                public final void run() {
                    Shell.Y(Shell.this, decorView);
                }
            });
        }
        s6 e02 = e0();
        if (e02 != null) {
            e02.I9(z10);
        }
    }
}
