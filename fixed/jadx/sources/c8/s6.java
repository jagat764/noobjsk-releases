package c8;

import ab.a;
import android.R;
import android.animation.Animator;
import android.animation.ArgbEvaluator;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.ComponentCallbacks2;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.net.MailTo;
import android.net.Uri;
import android.net.http.SslCertificate;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Message;
import android.os.SystemClock;
import android.print.PrintAttributes;
import android.print.PrintDocumentAdapter;
import android.print.PrintManager;
import android.provider.MediaStore;
import android.text.Html;
import android.text.Spanned;
import android.text.TextUtils;
import android.view.ContextThemeWrapper;
import android.view.DragEvent;
import android.view.GestureDetector;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.animation.AccelerateInterpolator;
import android.webkit.HttpAuthHandler;
import android.webkit.JavascriptInterface;
import android.webkit.URLUtil;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.lifecycle.Lifecycle;
import c8.s6;
import c8.xa;
import com.tuyafeng.support.widget.a;
import com.tuyafeng.support.widget.z;
import e8.c0;
import e8.i;
import e8.i0;
import e8.j;
import e8.k;
import e8.k0;
import e8.l;
import e8.m;
import e8.n0;
import e8.z0;
import f6.h;
import f8.h;
import f8.l0;
import f8.q;
import f8.w;
import h6.a;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.lang.ref.WeakReference;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import java.util.concurrent.Callable;
import mark.via.CustomTab;
import mark.via.Shell;
import mark.via.common.widget.f;
import mark.via.common.widget.k1;
import mark.via.common.widget.m;
import mark.via.common.widget.t;
import mark.via.common.widget.t0;
import mark.via.common.widget.v0;
import mark.via.download.e;
import mark.via.download.m;
import o5.a;
import org.json.JSONObject;
import org.simpleframework.xml.strategy.Name;
import ua.y;
import w5.k;
import x.k0;
import x6.n;
import y8.h;
import z5.a;

/* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
/* loaded from: classes.dex */
public class s6 extends Fragment implements o8.b, wa, r4.f, ComponentCallbacks2, o8.e, n0.a, k.a, l.a, c0.a, i.a, i0.a, k0.a, j.a, o8.d, o8.c {
    public mark.via.common.widget.t A0;
    public mark.via.common.widget.m B0;
    public mark.via.common.widget.f C0;
    public BroadcastReceiver D0;
    public ValueCallback E0;
    public ValueCallback F0;
    public WebChromeClient.CustomViewCallback G0;
    public long H0;
    public int I0;
    public xa J0;
    public int J1;
    public d8.e K0;
    public z0.a K1;
    public o4.a L0;
    public String[] L1;
    public ab.a M0;
    public GestureDetector N0;
    public mark.via.download.j1 O0;
    public c5.a P0;
    public n5.b Q0;
    public long T1;
    public int U0;
    public com.tuyafeng.support.widget.z U1;

    /* renamed from: f1, reason: collision with root package name */
    public String f2740f1;

    /* renamed from: h1, reason: collision with root package name */
    public j8.d f2742h1;

    /* renamed from: m0, reason: collision with root package name */
    public ua f2747m0;

    /* renamed from: n0, reason: collision with root package name */
    public w9.l f2749n0;

    /* renamed from: o0, reason: collision with root package name */
    public f8 f2751o0;

    /* renamed from: p0, reason: collision with root package name */
    public FrameLayout f2753p0;

    /* renamed from: q0, reason: collision with root package name */
    public ProgressBar f2755q0;

    /* renamed from: r0, reason: collision with root package name */
    public View f2757r0;

    /* renamed from: s0, reason: collision with root package name */
    public com.tuyafeng.support.widget.v f2759s0;

    /* renamed from: s1, reason: collision with root package name */
    public int f2760s1;

    /* renamed from: t0, reason: collision with root package name */
    public ImageView f2761t0;

    /* renamed from: t1, reason: collision with root package name */
    public int[] f2762t1;

    /* renamed from: u0, reason: collision with root package name */
    public com.tuyafeng.support.widget.a f2763u0;

    /* renamed from: u1, reason: collision with root package name */
    public mark.via.common.widget.v0 f2764u1;

    /* renamed from: v0, reason: collision with root package name */
    public mark.via.common.widget.g0 f2765v0;

    /* renamed from: w0, reason: collision with root package name */
    public LinearLayout f2767w0;

    /* renamed from: x0, reason: collision with root package name */
    public mark.via.common.widget.n0 f2769x0;

    /* renamed from: y0, reason: collision with root package name */
    public LinearLayout f2771y0;

    /* renamed from: z0, reason: collision with root package name */
    public ViewGroup f2773z0;
    public final tc R0 = new tc();
    public final Map S0 = new HashMap();
    public long T0 = 0;
    public boolean V0 = false;
    public int W0 = -1;
    public int X0 = -1;
    public boolean Y0 = false;
    public boolean Z0 = false;

    /* renamed from: a1, reason: collision with root package name */
    public boolean f2735a1 = false;

    /* renamed from: b1, reason: collision with root package name */
    public boolean f2736b1 = false;

    /* renamed from: c1, reason: collision with root package name */
    public final ColorDrawable f2737c1 = new ColorDrawable(0);

    /* renamed from: d1, reason: collision with root package name */
    public long f2738d1 = -1;

    /* renamed from: e1, reason: collision with root package name */
    public WeakReference f2739e1 = null;

    /* renamed from: g1, reason: collision with root package name */
    public int f2741g1 = 0;

    /* renamed from: i1, reason: collision with root package name */
    public String f2743i1 = null;

    /* renamed from: j1, reason: collision with root package name */
    public mark.via.common.widget.k1 f2744j1 = null;

    /* renamed from: k1, reason: collision with root package name */
    public boolean f2745k1 = false;

    /* renamed from: l1, reason: collision with root package name */
    public boolean f2746l1 = false;

    /* renamed from: m1, reason: collision with root package name */
    public a.InterfaceC0103a f2748m1 = null;

    /* renamed from: n1, reason: collision with root package name */
    public boolean f2750n1 = false;

    /* renamed from: o1, reason: collision with root package name */
    public final androidx.activity.o f2752o1 = new k(true);

    /* renamed from: p1, reason: collision with root package name */
    public final j5.c f2754p1 = new m();

    /* renamed from: q1, reason: collision with root package name */
    public boolean f2756q1 = true;

    /* renamed from: r1, reason: collision with root package name */
    public boolean f2758r1 = false;

    /* renamed from: v1, reason: collision with root package name */
    public boolean f2766v1 = false;

    /* renamed from: w1, reason: collision with root package name */
    public boolean f2768w1 = false;

    /* renamed from: x1, reason: collision with root package name */
    public final wa.a f2770x1 = new wa.r(this);

    /* renamed from: y1, reason: collision with root package name */
    public final Map f2772y1 = new HashMap();

    /* renamed from: z1, reason: collision with root package name */
    public int f2774z1 = 0;
    public int A1 = 0;
    public boolean B1 = false;
    public boolean C1 = false;
    public boolean D1 = false;
    public boolean E1 = false;
    public final v5.c F1 = new e();
    public j8.q G1 = null;
    public boolean H1 = false;
    public final View.OnLongClickListener I1 = new g();
    public final androidx.activity.result.b M1 = w2(new e.f(), new androidx.activity.result.a() { // from class: c8.p1
        @Override // androidx.activity.result.a
        public final void a(Object obj) {
            s6.S2(s6.this, (Map) obj);
        }
    });
    public mark.via.download.e N1 = null;
    public String O1 = null;
    public final androidx.activity.result.b P1 = z8.z1.d(this, new Runnable() { // from class: c8.a2
        @Override // java.lang.Runnable
        public final void run() {
            s6.this.M8();
        }
    });
    public final androidx.activity.result.b Q1 = z8.z1.d(this, new Runnable() { // from class: c8.l2
        @Override // java.lang.Runnable
        public final void run() {
            s6.this.N8();
        }
    });
    public final androidx.activity.result.b R1 = w2(new x5.d(), new androidx.activity.result.a() { // from class: c8.w2
        @Override // androidx.activity.result.a
        public final void a(Object obj) {
            s6.Q4(s6.this, (Uri) obj);
        }
    });
    public final androidx.activity.result.b S1 = z8.z1.e(this, null, null);

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class a implements m.d {
        public a() {
        }

        @Override // mark.via.common.widget.m.d
        public boolean a(ja.c cVar) {
            String G8 = s6.this.G8();
            w.d i10 = s6.this.B0.i(G8);
            if (cVar == null || i10 == null || TextUtils.isEmpty((CharSequence) i10.f12339b)) {
                return false;
            }
            String str = (String) i10.f12339b;
            z9.h c10 = z8.v2.c(cVar.d(), cVar.a());
            String a10 = s6.this.f2747m0.d1(G8) ? c10.a() : c10.getUrl();
            r4.a d10 = s6.this.d();
            if (d10 != null) {
                List A = d10.A();
                for (int size = A.size() - 1; size >= 0; size--) {
                    if (str.equalsIgnoreCase(i6.g0.f6993a.g((String) A.get(size), a10)) && d10.r(size)) {
                        return true;
                    }
                }
            }
            final String h10 = i6.g0.f6993a.h(a10, str);
            if (h10.isEmpty()) {
                return false;
            }
            if (!i6.i0.f7006a.t(h10)) {
                w5.k.l(s6.this.I()).d0(x7.u.X6).J(h10).V(R.string.copy, new k.m() { // from class: c8.r6
                    @Override // w5.k.m
                    public final void a(View view, k.p pVar) {
                        g6.n.a(s6.this.I(), h10, x7.u.hg);
                    }
                }).N(R.string.cancel, null).f0();
                return false;
            }
            t8.f.a().h(c10.b());
            s6.this.f2747m0.m0(str);
            s6.this.m9(h10);
            return true;
        }

        @Override // mark.via.common.widget.m.d
        public void b() {
            g6.i.g(s6.this, hb.b6.class);
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class b implements f.e {
        public b() {
        }

        @Override // mark.via.common.widget.f.e
        public void a() {
            s6.this.gb();
        }

        @Override // mark.via.common.widget.f.e
        public void b(v9.f fVar) {
            s6.this.t8(fVar);
        }

        @Override // mark.via.common.widget.f.e
        public void c() {
            g6.i.g(s6.this, va.c1.class);
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class c extends wa.s {

        /* renamed from: b, reason: collision with root package name */
        public final /* synthetic */ v9.f f2777b;

        /* renamed from: c, reason: collision with root package name */
        public final /* synthetic */ WeakReference f2778c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public c(Context context, v9.f fVar, WeakReference weakReference) {
            super(context);
            this.f2777b = fVar;
            this.f2778c = weakReference;
        }

        public static /* synthetic */ void b(c cVar, v9.f fVar, String str) {
            cVar.getClass();
            if (!"0".equals(str) || s6.this.C0 == null) {
                return;
            }
            s6.this.C0.setPassDetail(fVar);
        }

        public static /* synthetic */ v9.f c(v9.f fVar) {
            v9.f f10 = pa.r.i().f(fVar.b());
            if (f10 == null) {
                return null;
            }
            if (f10.h() == null && f10.e() == null) {
                return null;
            }
            return f10;
        }

        public static /* synthetic */ void d(final c cVar, WeakReference weakReference, final v9.f fVar) {
            cVar.getClass();
            WebView webView = (WebView) weakReference.get();
            if (webView == null) {
                return;
            }
            webView.evaluateJavascript(mb.a(s6.this.I(), g6.p.m(fVar.h()), g6.p.m(fVar.e())), new ValueCallback() { // from class: c8.v6
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    s6.c.b(s6.c.this, fVar, (String) obj);
                }
            });
        }

        @Override // wa.b
        public void onSuccess() {
            final v9.f fVar = this.f2777b;
            autodispose2.m mVar = (autodispose2.m) x6.f.h(new Callable() { // from class: c8.t6
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return s6.c.c(v9.f.this);
                }
            }).n(g7.a.c()).k(w6.b.b()).p(u8.b.a(s6.this.b1()));
            final WeakReference weakReference = this.f2778c;
            mVar.a(new a7.e() { // from class: c8.u6
                @Override // a7.e
                public final void accept(Object obj) {
                    s6.c.d(s6.c.this, weakReference, (v9.f) obj);
                }
            }, new x7.g0());
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class d implements t0.c {

        /* renamed from: a, reason: collision with root package name */
        public int f2780a;

        public d() {
        }

        @Override // mark.via.common.widget.t0.c
        public void a() {
            s6.this.ta();
        }

        @Override // mark.via.common.widget.t0.c
        public void b(int i10) {
            if (i10 == 1) {
                s6.this.fa(12);
                return;
            }
            if (i10 == 2) {
                s6.this.fa(13);
            } else if (i10 == 4) {
                s6.this.fa(23);
            } else {
                if (i10 != 8) {
                    return;
                }
                s6.this.fa(1);
            }
        }

        @Override // mark.via.common.widget.t0.c
        public void c(int i10) {
            int i11;
            int i12;
            if (i10 == 0) {
                i11 = x7.o.E0;
                i12 = x7.u.ge;
            } else if (i10 == 1) {
                i11 = x7.o.f12890r;
                i12 = x7.u.Ld;
            } else if (i10 == 2) {
                i11 = x7.o.f12867j0;
                i12 = x7.u.Zd;
            } else if (i10 == 4) {
                i11 = x7.o.f12916z1;
                i12 = x7.u.pf;
            } else if (i10 != 8) {
                i11 = -1;
                i12 = 0;
            } else {
                i11 = x7.o.X0;
                i12 = x7.u.ff;
            }
            if (i11 == -1 || this.f2780a == i11) {
                return;
            }
            this.f2780a = i11;
            s6.this.f2761t0.setImageDrawable(lb.b.a(s6.this.I(), i11, i12));
        }

        @Override // mark.via.common.widget.t0.c
        public void d() {
            s6.this.fb();
        }

        /* JADX WARN: Removed duplicated region for block: B:7:0x005b  */
        @Override // mark.via.common.widget.t0.c
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public int[] e(View view, int i10, int i11) {
            int[] iArr = new int[2];
            int height = ((View) view.getParent()).getHeight();
            int width = ((View) view.getParent()).getWidth();
            int dimensionPixelSize = s6.this.R0().getDimensionPixelSize(x7.n.f12819g);
            int width2 = view.getWidth();
            int height2 = view.getHeight();
            int i12 = width / 3;
            int i13 = 0;
            if (i10 >= i12) {
                if (i10 > i12 * 2) {
                    iArr[0] = (width - width2) - dimensionPixelSize;
                } else {
                    if (i11 >= ((height / 4) * 3) - dimensionPixelSize) {
                        iArr[0] = (width - width2) / 2;
                        if (i13 != 0 || i11 >= ((height / 4) * 3) - dimensionPixelSize) {
                            iArr[1] = (height - height2) - dimensionPixelSize;
                            i13 |= 80;
                        } else {
                            iArr[1] = (height - height2) / 2;
                        }
                        s6.this.f2749n0.i2(i13);
                        return iArr;
                    }
                    if (i10 < width / 2) {
                        iArr[0] = dimensionPixelSize;
                    } else {
                        iArr[0] = (width - width2) - dimensionPixelSize;
                    }
                }
                i13 = 5;
                if (i13 != 0) {
                }
                iArr[1] = (height - height2) - dimensionPixelSize;
                i13 |= 80;
                s6.this.f2749n0.i2(i13);
                return iArr;
            }
            iArr[0] = dimensionPixelSize;
            i13 = 3;
            if (i13 != 0) {
            }
            iArr[1] = (height - height2) - dimensionPixelSize;
            i13 |= 80;
            s6.this.f2749n0.i2(i13);
            return iArr;
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class e extends v5.c {
        public e() {
        }

        @Override // v5.c
        public void a(View view) {
            int id = view.getId();
            if (id == mark.via.common.widget.n0.f8854v) {
                if (s6.this.R8()) {
                    return;
                }
                if (!s6.this.f2769x0.o() || s6.this.f2749n0.v().o()) {
                    s6.this.mb();
                    return;
                } else {
                    s6.this.r8();
                    return;
                }
            }
            if (id == mark.via.common.widget.n0.f8856x) {
                if (s6.this.f2769x0.p()) {
                    s6.this.U9();
                    return;
                } else if (s6.this.f2769x0.n()) {
                    s6.this.rb();
                    return;
                } else {
                    s6.this.ka();
                    return;
                }
            }
            if (id == mark.via.common.widget.n0.f8857y) {
                s6.this.R8();
                s6.this.ba();
                return;
            }
            if (id == mark.via.common.widget.n0.f8855w) {
                s6.this.f2747m0.u1();
                return;
            }
            if (id == mark.via.common.widget.g0.f8791p) {
                s6.this.I8();
                return;
            }
            if (id == mark.via.common.widget.g0.f8792q) {
                s6.this.J8();
                return;
            }
            if (id == mark.via.common.widget.g0.f8795t) {
                s6.this.eb();
                return;
            }
            if (id == mark.via.common.widget.g0.f8794s) {
                s6.this.fa(23);
                return;
            }
            if (id == mark.via.common.widget.g0.f8793r) {
                if (s6.this.R8()) {
                    return;
                }
                if (s6.this.L0.d() != null) {
                    s6.this.f2747m0.V0();
                    return;
                } else {
                    s6.this.f2747m0.j1(null, true);
                    return;
                }
            }
            if (id == x7.p.f12923c) {
                s6.this.fa(5);
            } else if (id == x7.p.K1) {
                s6.this.R8();
            }
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class f implements SeekBar.OnSeekBarChangeListener {

        /* renamed from: a, reason: collision with root package name */
        public WeakReference f2783a = null;

        /* renamed from: b, reason: collision with root package name */
        public final /* synthetic */ TextView f2784b;

        /* renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f2785c;

        /* renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f2786d;

        public f(TextView textView, boolean z10, String str) {
            this.f2784b = textView;
            this.f2785c = z10;
            this.f2786d = str;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i10, boolean z10) {
            int i11 = (i10 * 5) + 50;
            this.f2784b.setText(String.format(Locale.ROOT, "%d%%", Integer.valueOf(i11)));
            WeakReference weakReference = this.f2783a;
            WebView webView = weakReference != null ? (WebView) weakReference.get() : null;
            if (webView != null) {
                webView.getSettings().setTextZoom(i11);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            t4.b C8 = s6.this.C8();
            if (C8 == null || i6.i0.f7006a.l(C8.getUrl())) {
                this.f2783a = null;
            } else {
                this.f2783a = new WeakReference(C8);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            int progress = (seekBar.getProgress() * 5) + 50;
            if (this.f2785c) {
                s6.this.f2747m0.Q1(this.f2786d, progress);
            } else {
                s6.this.f2749n0.J(progress);
            }
            w9.n.e().y(true);
            s6.this.f2747m0.m1(false);
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class g implements View.OnLongClickListener {
        public g() {
        }

        public static /* synthetic */ void b(g gVar, View view) {
            s6.this.R8();
            s6 s6Var = s6.this;
            s6Var.ca(g6.n.d(s6Var.I()));
        }

        public static /* synthetic */ void d(g gVar, List list, int i10, AdapterView adapterView, View view, int i11, long j10) {
            gVar.getClass();
            ja.c cVar = (ja.c) list.get(i11);
            if (cVar.d() == i10) {
                return;
            }
            if (z8.v2.g(cVar.d())) {
                s6.this.f2749n0.l1(cVar.a());
            }
            s6.this.f2749n0.q(cVar.d());
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            int id = view.getId();
            if (id == mark.via.common.widget.g0.f8795t) {
                s6 s6Var = s6.this;
                s6Var.fa(s6Var.f2749n0.s1());
            } else if (id == mark.via.common.widget.g0.f8794s) {
                s6 s6Var2 = s6.this;
                s6Var2.fa(s6Var2.f2749n0.h0());
            } else if (id == mark.via.common.widget.g0.f8793r) {
                s6 s6Var3 = s6.this;
                s6Var3.fa(s6Var3.f2749n0.E());
            } else if (id == mark.via.common.widget.g0.f8792q) {
                s6 s6Var4 = s6.this;
                s6Var4.fa(s6Var4.f2749n0.Y1());
            } else if (id == mark.via.common.widget.g0.f8791p) {
                s6 s6Var5 = s6.this;
                s6Var5.fa(s6Var5.f2749n0.k0());
            } else if (id == mark.via.common.widget.n0.f8855w) {
                s6.this.R8();
                s6.this.f2747m0.t1();
            } else {
                int i10 = 0;
                if (id == mark.via.common.widget.n0.f8857y) {
                    final String G8 = s6.this.G8();
                    if (!TextUtils.isEmpty(G8) && !u9.d.m(s6.this.I(), G8)) {
                        i10 = 1;
                    }
                    z5.a e10 = z5.a.e(s6.this.I());
                    if (i10 != 0) {
                        e10.a(new a.c(s6.this.X0(R.string.copy), new View.OnClickListener() { // from class: c8.w6
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view2) {
                                g6.n.a(s6.this.I(), G8, x7.u.ig);
                            }
                        }));
                    }
                    e10.a(new a.c(s6.this.X0(R.string.paste), new View.OnClickListener() { // from class: c8.x6
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            s6.g.b(s6.g.this, view2);
                        }
                    })).a(new a.c(s6.this.X0(x7.u.f13126ga), new View.OnClickListener() { // from class: c8.y6
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            s6.this.ga();
                        }
                    })).f(s6.this.f2769x0);
                } else if (id == mark.via.common.widget.n0.f8854v) {
                    final List e11 = z8.v2.e(s6.this.I());
                    int size = e11.size();
                    String[] strArr = new String[size];
                    final int I1 = s6.this.f2749n0.I1();
                    int i11 = -1;
                    while (i10 < size) {
                        strArr[i10] = ((ja.c) e11.get(i10)).g();
                        if (((ja.c) e11.get(i10)).d() == I1) {
                            i11 = i10;
                        }
                        i10++;
                    }
                    w5.k.l(s6.this.I()).d0(x7.u.Db).b0(strArr, i11, new AdapterView.OnItemClickListener() { // from class: c8.z6
                        @Override // android.widget.AdapterView.OnItemClickListener
                        public final void onItemClick(AdapterView adapterView, View view2, int i12, long j10) {
                            s6.g.d(s6.g.this, e11, I1, adapterView, view2, i12, j10);
                        }
                    }).f0();
                }
            }
            return true;
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class h implements w.b {
        public h() {
        }

        @Override // f8.w.b
        public void a() {
            s6.this.R8();
            s6.this.Fb();
        }

        @Override // f8.w.b
        public void b() {
            s6.this.R8();
            s6.this.lb();
        }

        @Override // f8.w.b
        public void c() {
            s6.this.R8();
            s6 s6Var = s6.this;
            s6Var.jb(s6Var.G8());
        }

        @Override // f8.w.b
        public void d() {
            s6.this.R8();
            s6 s6Var = s6.this;
            s6Var.Ua(s6Var.G8());
        }

        @Override // f8.w.b
        public void e() {
            s6.this.R8();
            s6 s6Var = s6.this;
            s6Var.hb(s6Var.G8());
        }

        @Override // f8.w.b
        public void f() {
            s6.this.R8();
            s6.this.o8();
        }

        @Override // f8.w.b
        public void g() {
            s6.this.M7();
        }

        @Override // f8.w.b
        public void h() {
            s6.this.R8();
            s6.this.Z9();
        }

        @Override // f8.w.b
        public void i(boolean z10) {
            s6.this.R8();
            if (z10) {
                s6.this.r8();
            } else {
                s6.this.c8();
            }
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class i implements q.b {
        public i() {
        }

        @Override // f8.q.b
        public void a() {
            i6.b.f6981a.f(s6.this.H8());
        }

        @Override // f8.q.b
        public void b() {
            i6.b.f6981a.e(s6.this.H8());
        }

        @Override // f8.q.b
        public void c() {
            i6.b.f6981a.a(s6.this.H8());
            s6.this.R8();
            s6.this.f2741g1 = 0;
        }

        @Override // f8.q.b
        public void d() {
            i6.b.f6981a.b(s6.this.H8());
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class j implements h.b {
        public j() {
        }

        @Override // f8.h.b
        public void a(boolean z10) {
            s6.this.u8(z10);
        }

        @Override // f8.h.b
        public void b(boolean z10) {
            s6.this.v8("");
            if (z10) {
                s6.this.R8();
                z8.f.e(s6.this.f2751o0);
            }
        }

        @Override // f8.h.b
        public void c(String str) {
            s6.this.v8(str);
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class k extends androidx.activity.o {
        public k(boolean z10) {
            super(z10);
        }

        @Override // androidx.activity.o
        public void d() {
            s6.this.w9();
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class l implements l0.b {
        public l() {
        }

        @Override // f8.l0.b
        public void a(int i10) {
            if (i10 < 0 || i10 >= s6.this.i()) {
                return;
            }
            s6.this.R8();
            s6 s6Var = s6.this;
            s6Var.i8((r4.a) s6Var.c().get(i10));
        }

        @Override // f8.l0.b
        public void b(int i10, int i11) {
            if (i11 == 4 || ((i11 == 1 && i10 != s6.this.k()) || ((i11 == 2 && s6.this.k() > i10) || (i11 == 3 && s6.this.k() < i10)))) {
                s6.this.R8();
            }
            s6.this.Z7(i10, i11);
        }

        @Override // f8.l0.b
        public void c(r4.f fVar) {
            s6.this.L0.r(fVar);
        }

        @Override // f8.l0.b
        public void d() {
            s6.this.f2747m0.j1(null, true);
        }

        @Override // f8.l0.b
        public void e(int i10) {
            s6.this.f2747m0.C0(i10);
        }

        @Override // f8.l0.b
        public void f() {
            s6.this.R8();
            s6.this.W9();
        }

        @Override // f8.l0.b
        public void g(r4.f fVar) {
            s6.this.L0.o(fVar);
        }

        @Override // f8.l0.b
        public boolean h(int i10, int i11) {
            return s6.this.L0.p(i10, i11);
        }

        @Override // f8.l0.b
        public void i(int i10) {
            s6.this.f2747m0.X1(i10);
            s6.this.R8();
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class m implements j5.c {
        public m() {
        }

        public static /* synthetic */ void a(m mVar, g5.c cVar, String str, h.a aVar, Boolean bool) {
            mVar.getClass();
            if (bool.booleanValue()) {
                y8.h.w(s6.this.j0(), aVar, cVar.f());
            } else {
                y8.h.s(s6.this.I(), cVar);
                g6.n.s(s6.this.I(), s6.this.Y0(x7.u.f13274r5, str));
            }
        }

        public static /* synthetic */ void c(m mVar, g5.c cVar, View view) {
            mVar.getClass();
            z8.f1.j(s6.this.I(), z8.f1.b(cVar));
        }

        @Override // j5.c
        public void J(final g5.c cVar, int i10, int i11) {
            if (s6.this.o1()) {
                boolean e10 = g5.b.e(i11);
                if (g5.b.a(i11)) {
                    final String q10 = g6.p.q(cVar.l(), 24);
                    String k10 = cVar.k();
                    boolean equals = "application/vnd.android.package-archive".equals(cVar.k());
                    if (e10 && equals) {
                        final h.a p10 = y8.h.p(s6.this.I(), cVar);
                        if (p10 != null) {
                            ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.a7
                                @Override // java.util.concurrent.Callable
                                public final Object call() {
                                    Boolean valueOf;
                                    valueOf = Boolean.valueOf(y8.h.y(s6.this.I(), cVar, p10));
                                    return valueOf;
                                }
                            }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(s6.this.b1()))).a(new a7.e() { // from class: c8.b7
                                @Override // a7.e
                                public final void accept(Object obj) {
                                    s6.m.a(s6.m.this, cVar, q10, p10, (Boolean) obj);
                                }
                            }, new x7.g0());
                            return;
                        } else {
                            g6.n.t(s6.this.I(), s6.this.Y0(x7.u.f13261q5, q10), s6.this.X0(x7.u.W6), new View.OnClickListener() { // from class: c8.c7
                                @Override // android.view.View.OnClickListener
                                public final void onClick(View view) {
                                    s6.m.c(s6.m.this, cVar, view);
                                }
                            });
                            return;
                        }
                    }
                    if (e10 && k10 != null && k10.startsWith("image/")) {
                        mark.via.download.i1.f(s6.this.I(), cVar.f());
                    }
                    g6.n.t(s6.this.I(), e10 ? s6.this.Y0(x7.u.f13261q5, q10) : s6.this.Y0(x7.u.f13274r5, q10), s6.this.X0(x7.u.yh), new View.OnClickListener() { // from class: c8.d7
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            s6.this.Q9();
                        }
                    });
                }
            }
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class n extends BroadcastReceiver {
        public n() {
        }

        public static /* synthetic */ void a(n nVar, String str) {
            nVar.getClass();
            int i10 = 0;
            if (str.length() > 1 && str.charAt(0) == str.charAt(str.length() - 1) && str.charAt(0) == '\"') {
                str = str.substring(1, str.length() - 1);
            }
            try {
                i10 = Integer.parseInt(str);
            } catch (Exception e10) {
                pc.a.b(e10);
            }
            z8.g2.f(s6.this.y0(), i10);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            t4.b C8 = s6.this.C8();
            if (C8 == null) {
                return;
            }
            if ("com.noobjsk.browse.MEDIA_PLAY".equals(action)) {
                String d10 = uc.d(C8.getContext());
                if (d10 != null) {
                    C8.evaluateJavascript(d10, new ValueCallback() { // from class: c8.e7
                        @Override // android.webkit.ValueCallback
                        public final void onReceiveValue(Object obj) {
                            s6.n.a(s6.n.this, (String) obj);
                        }
                    });
                    return;
                }
                return;
            }
            if ("com.noobjsk.browse.MEDIA_REWIND".equals(action) || "com.noobjsk.browse.MEDIA_FASTFORWARD".equals(action)) {
                s4.b.g(C8, uc.c(C8.getContext(), "com.noobjsk.browse.MEDIA_REWIND".equals(action) ? -15 : 15));
            }
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class o extends GestureDetector.SimpleOnGestureListener {
        public o() {
        }

        public static /* synthetic */ void a(o oVar, MotionEvent motionEvent, String str, String str2, String str3) {
            oVar.getClass();
            s6.this.n9((int) motionEvent.getRawX(), (int) motionEvent.getRawY(), z8.w2.f(str), str2, str3);
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public void onLongPress(final MotionEvent motionEvent) {
            if (s6.this.J0 == null) {
                s6.this.J0 = new xa();
                s6.this.J0.a(new xa.a() { // from class: c8.f7
                    @Override // c8.xa.a
                    public final void a(String str, String str2, String str3) {
                        s6.o.a(s6.o.this, motionEvent, str, str2, str3);
                    }
                });
            }
            Message obtainMessage = s6.this.J0.obtainMessage();
            obtainMessage.setTarget(s6.this.J0);
            t4.b C8 = s6.this.C8();
            if (C8 != null) {
                C8.requestFocusNodeHref(obtainMessage);
            }
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class p extends p4.a {
        public p() {
        }

        public static /* synthetic */ void G(p pVar, int i10, String str, View view) {
            r4.a d10 = s6.this.d();
            if (d10 == null || d10.getId() != i10) {
                return;
            }
            d10.v(str);
        }

        @Override // p4.a
        public int E(t4.b bVar, final String str, boolean z10, boolean z11) {
            if (s6.this.j9()) {
                return 3;
            }
            String url = bVar.getUrl();
            i6.i0 i0Var = i6.i0.f7006a;
            if (!i0Var.s(url) || !i0Var.s(str) || s6.this.f2747m0.c1(url)) {
                return super.E(bVar, str, z10, z11);
            }
            String b10 = i0Var.b(url);
            String b11 = i0Var.b(str);
            if (!b10.isEmpty() && b11.equalsIgnoreCase(b10)) {
                return super.E(bVar, str, z10, z11);
            }
            if (s6.this.o1() && !z11) {
                final int id = s6.this.d() != null ? s6.this.d().getId() : -1;
                g6.n.t(s6.this.j0(), b11.isEmpty() ? s6.this.X0(x7.u.V0) : s6.this.Y0(x7.u.W0, b11), s6.this.X0(x7.u.X0), new View.OnClickListener() { // from class: c8.g7
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        s6.p.G(s6.p.this, id, str, view);
                    }
                });
            }
            return 3;
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class q implements a.InterfaceC0103a {
        public q() {
        }

        public static /* synthetic */ void d(q qVar, int i10, String str, boolean z10) {
            if (i10 < 0 || i10 > s6.this.i()) {
                i10 = s6.this.k() + 1;
            }
            s6.this.f2747m0.g1(str, z10, i10);
        }

        @Override // o5.a.InterfaceC0103a
        public void a(String str, String str2) {
            if (str2 == null || str2.startsWith("text/") || "text".equalsIgnoreCase(str2)) {
                g6.n.b(s6.this.I(), str, null);
            }
        }

        @Override // o5.a.InterfaceC0103a
        public void b(String str, String str2) {
            int lastIndexOf;
            s6.this.Xa(new e.b().k(s6.this.f2749n0.H1()).c("attachment").g((str2 == null || str2.isEmpty() || (lastIndexOf = str2.lastIndexOf(46)) < 0) ? null : l5.c.c(str2.substring(lastIndexOf + 1), "application/octet-stream")).d(0L).j(str).e(str2).f(g6.p.f(str2)).b());
        }

        @Override // o5.a.InterfaceC0103a
        public void c(final String str, final boolean z10, final int i10) {
            if (str == null || str.isEmpty()) {
                return;
            }
            z8.h.c(s6.this.j0(), new Runnable() { // from class: c8.h7
                @Override // java.lang.Runnable
                public final void run() {
                    s6.q.d(s6.q.this, i10, str, z10);
                }
            });
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class r implements m.a {
        public r() {
        }

        @Override // e8.m.a
        public void a(HttpAuthHandler httpAuthHandler, String str, String str2) {
            s6.this.cb(httpAuthHandler, str, str2);
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class s implements e8.z0 {
        public s() {
        }

        @Override // e8.z0
        public void a(String str, String[] strArr, z0.a aVar) {
            s6.this.qa(str, strArr, aVar);
        }

        @Override // e8.z0
        public Context b() {
            return s6.this.y0();
        }

        @Override // e8.z0
        public void c(String[] strArr, z0.a aVar) {
            s6.this.pa(strArr, aVar);
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class t implements v0.a {
        public t() {
        }

        @Override // mark.via.common.widget.v0.a
        public boolean a() {
            if (s6.this.f2766v1) {
                return (s6.this.f2750n1 && s6.this.f2745k1 && !s6.this.f2756q1) ? false : true;
            }
            return false;
        }

        @Override // mark.via.common.widget.v0.a
        public void b(int i10) {
            if (i10 == 1) {
                if (s6.this.f2750n1) {
                    s6.this.w9();
                    return;
                } else {
                    s6.this.I8();
                    return;
                }
            }
            if (i10 == 2) {
                s6.this.J8();
                return;
            }
            if (i10 == 4) {
                s6.this.U8();
            } else {
                if (i10 != 8 || s6.this.f2745k1 || s6.this.f2749n0.l2() == 2) {
                    return;
                }
                s6.this.fb();
            }
        }

        @Override // mark.via.common.widget.v0.a
        public void c(int i10, int i11) {
        }

        @Override // mark.via.common.widget.v0.a
        public void d(View view, int i10) {
            if (i10 == 1) {
                ((ImageView) view).setImageDrawable(lb.b.a(s6.this.I(), x7.o.f12890r, x7.u.Ld));
            } else {
                if (i10 != 2) {
                    return;
                }
                ((ImageView) view).setImageDrawable(lb.b.a(s6.this.I(), x7.o.f12867j0, x7.u.Zd));
            }
        }

        @Override // mark.via.common.widget.v0.a
        public int signal() {
            t4.b C8 = s6.this.C8();
            if (C8 == null) {
                return 12;
            }
            int i10 = 0;
            boolean z10 = (C8.canScrollHorizontally(1) || C8.canScrollHorizontally(-1)) ? false : true;
            int i11 = 12 | ((z10 && s6.this.O7()) ? 1 : 0);
            if (z10 && s6.this.P7()) {
                i10 = 2;
            }
            return i11 | i10;
        }
    }

    /* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
    public class u implements d8.e {
        public u() {
        }

        public static /* synthetic */ void c(u uVar, JSONObject jSONObject) {
            f8.q qVar = (f8.q) s6.this.x0().n0(f8.q.f6020u0);
            if (qVar != null) {
                qVar.d3(jSONObject.optString("filter"));
            }
        }

        public static /* synthetic */ void d(u uVar, String str, String str2, String str3) {
            if (s6.this.R0.c(str) == 0) {
                s6.this.Xa(new e.b().j(str2).e(str3).b());
            } else {
                s6 s6Var = s6.this;
                s6Var.h8(str, str2, s6Var.R0.c(str));
            }
        }

        public static /* synthetic */ void o(u uVar, String str, String str2, View view, k.p pVar) {
            s6.this.f2747m0.h0(str, str2);
            s6.this.R8();
            r4.a n10 = s6.this.L0.n(s6.this.f2741g1);
            if (n10 != null) {
                i6.b.f6981a.c(new i6.e(n10.p()), str2);
            }
        }

        @JavascriptInterface
        public void addon(String str) {
            s6.this.h9(str);
        }

        @JavascriptInterface
        public int cmd(int i10) {
            if (i10 == 257) {
                w6.b.b().c().b(new Runnable() { // from class: c8.w7
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.X9(true);
                    }
                });
            } else if (i10 == 514) {
                n.b c10 = w6.b.b().c();
                final s6 s6Var = s6.this;
                c10.b(new Runnable() { // from class: c8.j7
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.ba();
                    }
                });
            } else {
                if (i10 == 515) {
                    return (s6.this.f2756q1 || s6.this.f2758r1) ? 1 : 0;
                }
                if (i10 == 516) {
                    w6.b.b().c().b(new Runnable() { // from class: c8.k7
                        @Override // java.lang.Runnable
                        public final void run() {
                            s6.this.ia();
                        }
                    });
                } else if (i10 == 517) {
                    n.b c11 = w6.b.b().c();
                    final s6 s6Var2 = s6.this;
                    c11.b(new Runnable() { // from class: c8.l7
                        @Override // java.lang.Runnable
                        public final void run() {
                            s6.this.q9();
                        }
                    });
                }
            }
            return 0;
        }

        @JavascriptInterface
        public void download(String str, final String str2, final String str3) {
            if (s6.this.i9(str)) {
                return;
            }
            Bundle c10 = v5.b.d().c("dl");
            final String string = c10 != null ? c10.getString(str2, null) : null;
            w6.b.b().c().b(new Runnable() { // from class: c8.m7
                @Override // java.lang.Runnable
                public final void run() {
                    s6.u.d(s6.u.this, str2, str3, string);
                }
            });
        }

        @JavascriptInterface
        public String getInstalledAddonID() {
            List<r5.c> o10 = s6.this.Q0.d().o();
            StringBuilder sb2 = new StringBuilder();
            sb2.append('[');
            for (r5.c cVar : o10) {
                if (cVar.c() != null && cVar.c().startsWith("https://app.viayoo.com/addons/")) {
                    String substring = cVar.c().substring(30);
                    if (TextUtils.isDigitsOnly(substring)) {
                        sb2.append(',');
                        sb2.append(substring);
                    }
                }
            }
            if (sb2.length() > 1) {
                sb2.deleteCharAt(1);
            }
            sb2.append(']');
            return sb2.toString();
        }

        @JavascriptInterface
        public void postMessage(String str, String str2) {
            if (s6.this.i9(str) || str2 == null || str2.length() < 2) {
                return;
            }
            try {
                final JSONObject jSONObject = new JSONObject(str2);
                int optInt = jSONObject.optInt("action", 0);
                if (optInt == 0) {
                    return;
                }
                pc.a.a("post message, action: %d, json: %s", Integer.valueOf(optInt), Integer.valueOf(str2.length()));
                switch (optInt) {
                    case 101:
                        final int optInt2 = jSONObject.optInt("runAt", 0);
                        final int optInt3 = jSONObject.optInt("from", 0);
                        if (optInt3 == 0 || optInt2 == 0) {
                            return;
                        }
                        z8.h.c(s6.this.j0(), new Runnable() { // from class: c8.i7
                            @Override // java.lang.Runnable
                            public final void run() {
                                s6.this.va(s6.this.L0.q(optInt3), optInt2);
                            }
                        });
                        return;
                    case 102:
                        z8.h.c(s6.this.j0(), new Runnable() { // from class: c8.o7
                            @Override // java.lang.Runnable
                            public final void run() {
                                s6.u.c(s6.u.this, jSONObject);
                            }
                        });
                        return;
                    case 103:
                        final String optString = jSONObject.optString("host");
                        final String optString2 = jSONObject.optString("filter");
                        if (!optString.isEmpty() && !optString2.isEmpty()) {
                            z8.h.c(s6.this.j0(), new Runnable() { // from class: c8.p7
                                @Override // java.lang.Runnable
                                public final void run() {
                                    w5.k.l(s6.this.I()).d0(x7.u.L).J(s6.this.I().getResources().getString(x7.u.f13311u3) + "(" + r1 + ")").V(R.string.ok, new k.m() { // from class: c8.n7
                                        @Override // w5.k.m
                                        public final void a(View view, k.p pVar) {
                                            s6.u.o(s6.u.this, r2, r3, view, pVar);
                                        }
                                    }).N(R.string.cancel, null).f0();
                                }
                            });
                            return;
                        }
                        return;
                    case 104:
                        String optString3 = jSONObject.optString("url");
                        String optString4 = jSONObject.optString("name");
                        if (!optString3.isEmpty() && !optString4.isEmpty()) {
                            v5.b.a().e("dl").f(60).d(optString3, optString4).a();
                            return;
                        }
                        return;
                    case 105:
                        final String optString5 = jSONObject.optString("text");
                        if (optString5.isEmpty()) {
                            return;
                        }
                        z8.h.d(s6.this, new Runnable() { // from class: c8.q7
                            @Override // java.lang.Runnable
                            public final void run() {
                                s6.this.Da(optString5);
                            }
                        });
                        return;
                    case 106:
                        final String optString6 = jSONObject.optString("text");
                        z8.h.d(s6.this, new Runnable() { // from class: c8.r7
                            @Override // java.lang.Runnable
                            public final void run() {
                                s6.this.f2747m0.C1(optString6);
                            }
                        });
                        return;
                    case 107:
                        final String optString7 = jSONObject.optString("url");
                        if (!optString7.isEmpty()) {
                            w6.b.b().c().b(new Runnable() { // from class: c8.s7
                                @Override // java.lang.Runnable
                                public final void run() {
                                    s6.this.Xa(new e.b().j(optString7).b());
                                }
                            });
                            break;
                        } else {
                            return;
                        }
                    case 108:
                        break;
                    case 109:
                        final boolean z10 = jSONObject.optInt("show", 0) > 0;
                        w6.b.b().c().b(new Runnable() { // from class: c8.u7
                            @Override // java.lang.Runnable
                            public final void run() {
                                s6.this.Bb(z10);
                            }
                        });
                        return;
                    case 110:
                        final String optString8 = jSONObject.optString("user");
                        final String optString9 = jSONObject.optString("pass");
                        final String optString10 = jSONObject.optString("url");
                        w6.b.b().c().b(new Runnable() { // from class: c8.v7
                            @Override // java.lang.Runnable
                            public final void run() {
                                s6.this.T7(optString10, optString8, optString9);
                            }
                        });
                        return;
                    default:
                        return;
                }
                w6.b.b().c().b(new Runnable() { // from class: c8.t7
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.ob(false);
                    }
                });
            } catch (Exception e10) {
                pc.a.i(e10);
            }
        }

        @JavascriptInterface
        public void record(String str, String str2) {
            if (str == null || str.isEmpty() || str.startsWith("file://")) {
                return;
            }
            s6.this.f2747m0.h0(str, str2);
        }

        @JavascriptInterface
        public void toast(String str) {
            g6.n.s(s6.this.I(), str);
        }

        public /* synthetic */ u(s6 s6Var, k kVar) {
            this();
        }
    }

    public static /* synthetic */ void A4(s6 s6Var, String str, Bundle bundle) {
        s6Var.getClass();
        if (bundle.getString(Name.MARK) != null) {
            s6Var.f2747m0.y1();
        }
        s6Var.L0().x("bookmarkDialogResult2");
    }

    public static /* synthetic */ void A5(final s6 s6Var, mark.via.common.widget.o0 o0Var) {
        s6Var.getClass();
        pc.a.a("init home view done", new Object[0]);
        s6Var.f2751o0.setWindowBackgroundImage(o0Var);
        s6Var.f2753p0.post(new Runnable() { // from class: c8.h6
            @Override // java.lang.Runnable
            public final void run() {
                s6.this.zb();
            }
        });
    }

    public static /* synthetic */ j7.f B3(final s6 s6Var, final String str, final String str2, final String str3, final int i10, String str4) {
        s6Var.getClass();
        final List a10 = j8.u.a(str4);
        if (a10.isEmpty()) {
            g6.n.q(s6Var.I(), x7.u.L1);
            return null;
        }
        z8.h.c(s6Var.j0(), new Runnable() { // from class: c8.e5
            @Override // java.lang.Runnable
            public final void run() {
                s6.m3(s6.this, str, str2, str3, a10, i10);
            }
        });
        return null;
    }

    public static /* synthetic */ void B4(final s6 s6Var, final mark.via.download.e eVar, w.d dVar) {
        s6Var.getClass();
        int intValue = ((Integer) dVar.f12338a).intValue();
        if (intValue == 2) {
            g6.n.q(s6Var.I(), x7.u.R3);
            return;
        }
        if (intValue == 3) {
            g6.n.r(s6Var.I(), x7.u.Wf, x7.u.S5, new View.OnClickListener() { // from class: c8.b3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.this.na(eVar);
                }
            });
            return;
        }
        long j10 = s6Var.P0.j((g5.c) dVar.f12339b);
        if (j10 > 0) {
            mark.via.download.a.c(s6Var.I(), j10);
            g6.n.r(s6Var.I(), x7.u.f13050b4, x7.u.yh, new View.OnClickListener() { // from class: c8.c3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.this.Q9();
                }
            });
        }
    }

    public static /* synthetic */ void B5(s6 s6Var, String str, String str2, View view) {
        s6Var.getClass();
        if (z8.b0.p(str)) {
            g6.n.s(s6Var.I(), s6Var.Y0(x7.u.gg, str2));
        }
    }

    public static /* synthetic */ void C3(s6 s6Var, String str, Bundle bundle) {
        s6Var.getClass();
        List<l8.a> a10 = l8.b.a(bundle);
        if (a10 != null && !a10.isEmpty()) {
            for (l8.a aVar : a10) {
                int b10 = aVar.b();
                if (b10 == 1) {
                    s6Var.f2747m0.j1(aVar.a(), true);
                } else if (b10 == 2) {
                    s6Var.f2747m0.j1(aVar.a(), false);
                } else if (b10 != 3) {
                    s6Var.Da(aVar.a());
                } else {
                    s6Var.g(new r4.b(aVar.a()), s6Var.f2747m0.S0(), false);
                }
            }
        }
        s6Var.L0().x("result");
    }

    public static /* synthetic */ void C4(final s6 s6Var, View view, k.p pVar) {
        s6Var.getClass();
        if (g6.e.e(pVar.f12470c, 1)) {
            return;
        }
        w9.a v10 = s6Var.f2749n0.v();
        boolean p10 = v10.p();
        boolean z10 = pVar.f12469b;
        if (p10 != z10) {
            v10.I(z10);
            s6Var.f2749n0.q0(v10);
        }
        ((autodispose2.n) s6Var.f2747m0.O1(z8.c1.n(pVar.f12470c[0]), pVar.f12469b).I(u8.b.a(s6Var.b1()))).a(new a7.e() { // from class: c8.h0
            @Override // a7.e
            public final void accept(Object obj) {
                s6.Z3(s6.this, (Boolean) obj);
            }
        }, new x7.g0());
    }

    public static /* synthetic */ void C5(s6 s6Var, ValueAnimator valueAnimator) {
        if (s6Var.g1()) {
            int intValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
            s6Var.f2751o0.k(intValue, valueAnimator.getAnimatedFraction() != 1.0f);
            s6Var.f2767w0.setBackgroundColor(intValue);
            mark.via.common.widget.m mVar = s6Var.B0;
            if (mVar != null) {
                mVar.setBackgroundColor(intValue);
            }
        }
    }

    public static /* synthetic */ void D3(final s6 s6Var) {
        final androidx.fragment.app.q s02 = s6Var.s0();
        if (s02 == null) {
            return;
        }
        s02.runOnUiThread(new Runnable() { // from class: c8.g0
            @Override // java.lang.Runnable
            public final void run() {
                s6.O5(s6.this, s02);
            }
        });
    }

    public static /* synthetic */ void D5(s6 s6Var) {
        boolean K1 = s6Var.f2749n0.K1();
        boolean z10 = !K1;
        s6Var.f2749n0.b(z10);
        s6Var.Ma(z10);
        s6Var.ub();
        g6.n.s(s6Var.I(), s6Var.Y0(!K1 ? x7.u.f13053b7 : x7.u.f13039a7, s6Var.X0(x7.u.G)));
    }

    public static /* synthetic */ void E4(s6 s6Var, ImageView imageView) {
        s6Var.getClass();
        imageView.setClickable(true);
        imageView.setFocusable(true);
        imageView.setId(x7.p.f12971s);
        imageView.setImageResource(x7.o.E0);
        imageView.setImageDrawable(lb.b.a(s6Var.I(), x7.o.E0, x7.u.ge));
        imageView.setColorFilter(-1);
        imageView.setBackgroundResource(x7.o.f12848d);
        imageView.setContentDescription(s6Var.X0(x7.u.kg));
        imageView.setVisibility(8);
        if (Build.VERSION.SDK_INT >= 21) {
            imageView.setElevation(g6.y.h(s6Var.I(), 12.0f));
        }
        s6Var.f2773z0.addView(imageView);
    }

    public static /* synthetic */ void E5(s6 s6Var, String str, Bundle bundle) {
        s6Var.getClass();
        s6Var.f2747m0.F1(bundle.getStringArray("tabs"), bundle.getString("selected"));
        s6Var.L0().x("restore_tabs");
    }

    public static /* synthetic */ void F3(final s6 s6Var, final String str) {
        if (str != null) {
            s6Var.getClass();
            if (!str.isEmpty()) {
                w5.k.l(s6Var.I()).d0(x7.u.f13357xa).J(str).N(R.string.cancel, null).R(R.string.copy, new View.OnClickListener() { // from class: c8.o2
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        g6.n.a(s6.this.I(), str, x7.u.hg);
                    }
                }).V(i6.i0.f7006a.t(str) ? x7.u.R : x7.u.Mb, new k.m() { // from class: c8.p2
                    @Override // w5.k.m
                    public final void a(View view, k.p pVar) {
                        s6.n5(s6.this, str, view, pVar);
                    }
                }).f0();
                return;
            }
        }
        g6.n.q(s6Var.I(), x7.u.f13344wa);
    }

    public static /* synthetic */ void G3(s6 s6Var) {
        s6Var.getClass();
        ia.d.g(pa.r.f(), s6Var.Q0.d());
    }

    public static /* synthetic */ j7.f G4(s6 s6Var, Integer num) {
        s6Var.getClass();
        int intValue = num == null ? 4 : num.intValue();
        if (intValue == 0) {
            s6Var.M7();
            g6.n.q(s6Var.I(), x7.u.Fa);
            mark.via.common.widget.n0 n0Var = s6Var.f2769x0;
            if (n0Var == null) {
                return null;
            }
            n0Var.v(false);
            return null;
        }
        if (intValue == 3) {
            g6.n.q(s6Var.I(), x7.u.yf);
            return null;
        }
        if (intValue == 1) {
            g6.n.q(s6Var.I(), x7.u.N1);
            return null;
        }
        if (intValue != 4) {
            return null;
        }
        g6.n.q(s6Var.I(), x7.u.M1);
        return null;
    }

    public static /* synthetic */ void G5(s6 s6Var, View view, k.p pVar) {
        int i10 = s6Var.i();
        if (i10 <= 0) {
            return;
        }
        int[] iArr = new int[i10];
        int i11 = i10 - 1;
        int i12 = 0;
        while (i11 >= 0) {
            iArr[i12] = i11;
            i11--;
            i12++;
        }
        s6Var.Y7(iArr);
    }

    public static /* synthetic */ void H3(s6 s6Var, String[] strArr, AdapterView adapterView, View view, int i10, long j10) {
        s6Var.getClass();
        s6Var.N7(strArr[i10], s6Var.E8());
    }

    public static /* synthetic */ void H5(s6 s6Var, o9.b bVar) {
        s6Var.getClass();
        if (bVar.c() != null) {
            s6Var.l8(bVar.c());
        } else {
            s6Var.V7(bVar.g(), bVar.e());
        }
    }

    public static /* synthetic */ void I3(s6 s6Var, int i10, TextView textView) {
        s6Var.getClass();
        textView.setText(String.format(Locale.ROOT, "%d%%", Integer.valueOf(i10)));
        textView.setGravity(17);
        textView.setTextSize(0, x8.h.s(s6Var.I()));
        textView.setTextColor(g6.e.a(s6Var.I(), x7.k.f12796k));
    }

    public static /* synthetic */ void I5(s6 s6Var, String str, Bundle bundle) {
        s6Var.getClass();
        if (bundle.getInt("result_id", -1) >= 0) {
            w9.n.e().w(true);
            if (u9.d.m(s6Var.I(), s6Var.G8())) {
                s6Var.f2747m0.y1();
            } else {
                g6.n.q(s6Var.I(), x7.u.f13373z0);
            }
        }
        s6Var.L0().x("fav_result");
    }

    public static /* synthetic */ x5.a J3(String str, String str2) {
        o9.c d10 = pa.r.d();
        o9.a f10 = d10.f(str);
        if (f10 == null) {
            f10 = d10.j(str2);
        }
        return x5.a.f(f10);
    }

    public static /* synthetic */ x5.a J4(String str) {
        v9.g i10 = pa.r.i();
        return x5.a.f(!i10.j() ? i10.e(str) : null);
    }

    public static /* synthetic */ void J5(s6 s6Var, float f10, boolean z10) {
        s6Var.getClass();
        int i10 = 0;
        int i11 = 1;
        boolean z11 = ((double) Math.abs(f10)) > 0.8d;
        if (z10 && z11) {
            s6Var.fa(f10 > 0.0f ? s6Var.f2749n0.b2() : s6Var.f2749n0.j1());
        }
        if (z11) {
            int b22 = f10 > 0.0f ? s6Var.f2749n0.b2() : s6Var.f2749n0.j1();
            if (b22 == 10) {
                i10 = -1;
            } else if (b22 == 11) {
                i10 = 1;
            }
        }
        if (s6Var.f2774z1 == i10) {
            return;
        }
        s6Var.f2774z1 = i10;
        int i12 = s6Var.i();
        if (i10 == 0) {
            s6Var.f2765v0.l(-1, i12);
            return;
        }
        int k10 = s6Var.k() + 1 + i10;
        if (k10 <= 0) {
            i11 = i12;
        } else if (k10 <= i12) {
            i11 = k10;
        }
        s6Var.f2765v0.l(i11, i12);
    }

    public static /* synthetic */ void K3(s6 s6Var, boolean z10) {
        if (s6Var.g1()) {
            s6Var.wb();
            if (!s6Var.f2750n1) {
                s6Var.f2747m0.R1(z10);
                return;
            }
            Intent intent = s6Var.j0().getIntent();
            if (intent != null) {
                s6Var.f2747m0.q1(intent);
            }
        }
    }

    public static /* synthetic */ void K5(s6 s6Var, String str, Bundle bundle) {
        s6Var.f2747m0.w1();
        s6Var.L0().x("favoriteChanged");
    }

    public static /* synthetic */ void L3(s6 s6Var, x5.a aVar) {
        s6Var.getClass();
        s6Var.M9(aVar.d() ? ((o9.a) aVar.b()).b() : null);
    }

    public static /* synthetic */ void L4(final s6 s6Var, String str, String str2, Integer num) {
        s6Var.getClass();
        if (num.intValue() != -1 && (!w8.e.f12485a.contains("huawei") || s6Var.f2749n0.M2() >= 1)) {
            a8.u1.v3(str, str2).f3(s6Var.x0(), null);
            return;
        }
        w9.l lVar = s6Var.f2749n0;
        lVar.a1(lVar.M2() + 1);
        w5.k.l(s6Var.I()).d0(x7.u.f13334w0).I(x7.u.f13355x8).V(x7.u.f13128gc, new k.m() { // from class: c8.j2
            @Override // w5.k.m
            public final void a(View view, k.p pVar) {
                w8.e.g(s6.this.I());
            }
        }).N(R.string.cancel, null).f0();
    }

    public static /* synthetic */ void L5(s6 s6Var, String str, Bundle bundle) {
        v9.f h10;
        s6Var.getClass();
        String string = bundle.getString(Name.MARK);
        if (string != null && (h10 = pa.r.i().h(string)) != null) {
            s6Var.t8(h10);
        }
        s6Var.x0().x("passresult");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void La(int i10, int i11, boolean z10) {
        f8.h hVar = (f8.h) x0().n0(f8.h.f5984v0);
        if (hVar == null) {
            return;
        }
        hVar.f3(i10, i11, z10);
    }

    public static /* synthetic */ void M3(s6 s6Var, Intent intent, View view) {
        s6Var.getClass();
        try {
            s6Var.N2(intent);
        } catch (Exception unused) {
            g6.n.q(s6Var.I(), x7.u.qg);
        }
    }

    public static /* synthetic */ void M4(s6 s6Var, WeakReference weakReference, Integer num) {
        s6Var.getClass();
        if (((t4.b) weakReference.get()) == null || num.intValue() != 3) {
            return;
        }
        s6Var.M7();
    }

    public static /* synthetic */ void N3(s6 s6Var, String str, View view, k.p pVar) {
        if (s6Var.f2747m0.z0(str)) {
            w9.n.e().s(true);
            s6Var.f2747m0.y1();
        }
    }

    public static /* synthetic */ void N4(s6 s6Var, Boolean bool) {
        s6Var.getClass();
        if (bool.booleanValue()) {
            g6.n.q(s6Var.j0(), x7.u.f13084da);
        }
    }

    public static /* synthetic */ void O3(s6 s6Var, List list, int i10, boolean z10, String[] strArr, AdapterView adapterView, View view, int i11, long j10) {
        s6Var.getClass();
        ja.c cVar = (ja.c) list.get(i11);
        if (cVar.d() == i10) {
            return;
        }
        if (z10) {
            s6Var.f2749n0.v2(cVar.d());
            if (z8.b4.f(cVar.d())) {
                s6Var.f2749n0.H2(cVar.a());
            }
        } else {
            s6Var.f2749n0.I(cVar.d());
            if (z8.b4.f(cVar.d())) {
                s6Var.f2749n0.a2(cVar.a());
            }
        }
        s6Var.f2747m0.l1();
        String G8 = s6Var.G8();
        if (!u9.d.m(s6Var.I(), G8)) {
            String f10 = i6.i0.f7006a.f(G8);
            if (!TextUtils.isEmpty(f10) && !"pan.baidu.com".equalsIgnoreCase(f10) && !"yun.baidu.com".equalsIgnoreCase(f10) && !"eyun.baidu.com".equalsIgnoreCase(f10)) {
                s6Var.ka();
            }
        }
        g6.n.s(s6Var.I(), s6Var.Y0(x7.u.f13221n7, s6Var.X0(x7.u.C0), strArr[i11]));
        s6Var.R8();
    }

    public static /* synthetic */ void O4(s6 s6Var, DialogInterface dialogInterface) {
        r4.a d10 = s6Var.L0.d();
        if (d10 != null) {
            d10.o();
        }
    }

    public static /* synthetic */ void O5(s6 s6Var, Activity activity) {
        c5.a aVar;
        s6Var.getClass();
        int B = z8.b0.B(activity);
        pc.a.a("on network changed, current: %d", Integer.valueOf(B));
        if (B != 0 && (aVar = s6Var.P0) != null && aVar.i()) {
            mark.via.download.a.d(activity);
        }
        boolean z10 = 2 != B;
        if (z10 != s6Var.f2749n0.g2().x()) {
            s6Var.f2749n0.g2().a0(z10);
            s6Var.f2747m0.l1();
        }
    }

    public static /* synthetic */ void P3(s6 s6Var, View view, k.p pVar) {
        s6Var.getClass();
        if (pVar.f12469b) {
            w9.a v10 = s6Var.f2749n0.v();
            v10.C(false);
            s6Var.f2749n0.q0(v10);
        }
        s6Var.j0().finish();
    }

    public static /* synthetic */ void P5(s6 s6Var) {
        if (s6Var.C1) {
            s6Var.f2767w0.setVisibility(0);
        }
        if (s6Var.D1) {
            s6Var.ab();
        }
        s6Var.E1 = false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x0023, code lost:
    
        if (r5.d() != false) goto L18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x0034, code lost:
    
        r2 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0032, code lost:
    
        if (g6.y.C(r1) != false) goto L18;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static /* synthetic */ void Q3(final s6 s6Var, mark.via.common.widget.t tVar) {
        boolean d10 = s6Var.f2749n0.d();
        int i10 = s6Var.U0;
        boolean z10 = false;
        boolean z11 = i10 == 0;
        i9.a E2 = s6Var.f2749n0.E2();
        if (!d10) {
            if (!z11 || !E2.c()) {
                if (z11) {
                    i10 = s6Var.f2749n0.c0();
                }
            }
        }
        Context I = s6Var.I();
        int i11 = R.color.white;
        int b10 = g6.f.b(I, d10 ? x7.m.f12809h : z10 ? x7.m.f12808g : R.color.white);
        Context I2 = s6Var.I();
        if (d10) {
            i11 = x7.m.f12806e;
        } else if (z10) {
            i11 = x7.m.f12805d;
        }
        tVar.y(b10, g6.f.b(I2, i11));
        tVar.setTabs(s6Var.L0.c());
        tVar.setOnDeleteItemClickListener(new t.d() { // from class: c8.y5
            @Override // mark.via.common.widget.t.d
            public final void a(int i12) {
                s6.this.f2747m0.C0(i12);
            }
        });
        tVar.setOnNewTabButtonClickListener(new t.h() { // from class: c8.z5
            @Override // mark.via.common.widget.t.h
            public final void onClick(View view) {
                s6.this.f2747m0.j1(null, true);
            }
        });
        tVar.setOnTabItemClickListener(new t.i() { // from class: c8.a6
            @Override // mark.via.common.widget.t.i
            public final void a(int i12) {
                s6.this.f2747m0.X1(i12);
            }
        });
        tVar.setOnMoveTabListener(new t.g() { // from class: c8.b6
            @Override // mark.via.common.widget.t.g
            public final boolean onMove(int i12, int i13) {
                boolean p10;
                p10 = s6.this.L0.p(i12, i13);
                return p10;
            }
        });
        tVar.setOnDeleteTabsListener(new t.e() { // from class: c8.c6
            @Override // mark.via.common.widget.t.e
            public final void b(int i12, int i13) {
                s6.this.Z7(i12, i13);
            }
        });
        tVar.setOnDuplicateTabListener(new t.f() { // from class: c8.d6
            @Override // mark.via.common.widget.t.f
            public final void a(int i12) {
                s6.p4(s6.this, i12);
            }
        });
    }

    public static /* synthetic */ void Q4(s6 s6Var, Uri uri) {
        if (uri == null) {
            s6Var.getClass();
            return;
        }
        s6Var.I().getContentResolver().takePersistableUriPermission(uri, 3);
        s6Var.f2749n0.p(uri.toString());
        s6Var.M8();
    }

    public static /* synthetic */ void Q5(s6 s6Var, Integer num) {
        s6Var.getClass();
        if (num.intValue() == 3) {
            s6Var.c8();
        } else {
            s6Var.r8();
        }
    }

    public static /* synthetic */ x5.a R4(String str, String str2) {
        v9.g i10 = pa.r.i();
        String m10 = i10.m(i6.i0.f7006a.e(str), str2);
        return x5.a.f(m10 == null ? null : i10.f(m10));
    }

    public static /* synthetic */ void S2(s6 s6Var, Map map) {
        z0.a aVar = s6Var.K1;
        if (aVar == null) {
            s6Var.L1 = null;
            return;
        }
        if (map == null) {
            aVar.a(s6Var.L1, false);
            s6Var.K1 = null;
            s6Var.L1 = null;
            return;
        }
        HashSet hashSet = new HashSet();
        String[] strArr = s6Var.L1;
        if (strArr != null) {
            for (String str : strArr) {
                if (map.get(str) != Boolean.FALSE) {
                    hashSet.add(str);
                }
            }
        }
        s6Var.K1.a((String[]) hashSet.toArray(new String[0]), false);
        s6Var.K1 = null;
        s6Var.L1 = null;
        if (hashSet.isEmpty()) {
            z8.z1.f(s6Var.j0());
        }
    }

    public static /* synthetic */ void S3(s6 s6Var, androidx.lifecycle.h hVar, Lifecycle.Event event) {
        f8 f8Var;
        s6Var.getClass();
        if (event != Lifecycle.Event.ON_DESTROY || (f8Var = s6Var.f2751o0) == null) {
            return;
        }
        f8Var.setBlurEnabled(false);
        s6Var.f2751o0.setDescendantFocusability(262144);
    }

    public static /* synthetic */ void S4(s6 s6Var, int i10, boolean z10, int i11, TextView textView, String str, mark.via.common.widget.w0 w0Var) {
        s6Var.getClass();
        w0Var.setMax(30);
        w0Var.setProgress((i10 - 50) / 5);
        if (!z10) {
            i11 = 100;
        }
        w0Var.setHighlightProgress((i11 - 50) / 5);
        z8.r3.g(w0Var);
        w0Var.setMinimumHeight(g6.y.h(s6Var.I(), 2.0f));
        w0Var.setOnSeekBarChangeListener(s6Var.new f(textView, z10, str));
    }

    public static /* synthetic */ j7.f T2(s6 s6Var, Integer num) {
        s6Var.getClass();
        int intValue = num == null ? 2 : num.intValue();
        if (intValue != 0) {
            if (intValue != 1) {
                return null;
            }
            g6.n.q(s6Var.I(), x7.u.N1);
            return null;
        }
        t4.b C8 = s6Var.C8();
        d8.g.c().e(C8.getUrl());
        C8.setAccentColor(-1);
        s6Var.yb(-1, false);
        g6.n.q(s6Var.I(), x7.u.Ea);
        return null;
    }

    public static /* synthetic */ void T3(s6 s6Var, int[] iArr, final String str, View view, k.p pVar) {
        final int i10;
        s6Var.getClass();
        int[] iArr2 = pVar.f12468a;
        if (iArr2 == null || iArr2.length <= 0) {
            i10 = 0;
        } else {
            i10 = 0;
            for (int i11 : iArr2) {
                if (i11 > 0) {
                    i10 += iArr[i11];
                }
            }
        }
        String[] strArr = pVar.f12470c;
        final String str2 = (strArr == null || strArr.length <= 0) ? null : strArr[0];
        if (g6.p.f(str2) && i10 == 0) {
            return;
        }
        final String E8 = s6Var.E8();
        z8.h.b(new Runnable() { // from class: c8.k2
            @Override // java.lang.Runnable
            public final void run() {
                z8.h2.a(str, E8, i10, str2);
            }
        });
        g6.n.q(s6Var.I(), x7.u.Pa);
    }

    public static /* synthetic */ void T4(s6 s6Var, View view) {
        String G8 = s6Var.G8();
        if (G8 == null || G8.isEmpty()) {
            return;
        }
        z8.f1.k(s6Var.I(), G8);
    }

    public static /* synthetic */ void U3(s6 s6Var, List list, View view, k.p pVar) {
        int k10 = s6Var.k() + 1;
        int size = list.size();
        int i10 = 0;
        while (i10 < size) {
            s6Var.f2747m0.g1((String) list.get(i10), i10 == size + (-1), k10);
            i10++;
            k10++;
        }
    }

    public static /* synthetic */ void U5(s6 s6Var, Boolean bool) {
        s6Var.getClass();
        if (bool.booleanValue()) {
            g6.n.q(s6Var.j0(), x7.u.f13070ca);
        }
    }

    public static /* synthetic */ j7.f V2(k8.o oVar, Integer num) {
        oVar.a(Integer.valueOf(num == null ? 0 : num.intValue()));
        return null;
    }

    public static /* synthetic */ void V3(s6 s6Var, FragmentManager fragmentManager, String str, Bundle bundle) {
        s6Var.getClass();
        String string = bundle.getString("text", null);
        if (string != null) {
            s6Var.f2749n0.e2(string);
            s6Var.M7();
        }
        fragmentManager.x("edit_text_result");
    }

    public static /* synthetic */ void W2(s6 s6Var, boolean z10, int i10, DialogInterface dialogInterface) {
        if (z10) {
            s6Var.aa(i10 | 4);
        } else {
            s6Var.getClass();
        }
    }

    public static /* synthetic */ void W3(final s6 s6Var, final String str, String str2, String str3, AdapterView adapterView, View view, int i10, long j10) {
        s6Var.getClass();
        if (i10 == 1) {
            g7.a.c().d(new Runnable() { // from class: c8.i3
                @Override // java.lang.Runnable
                public final void run() {
                    pa.r.i().c(str, false);
                }
            });
            return;
        }
        if (i10 == 2) {
            return;
        }
        final v9.f fVar = new v9.f();
        fVar.j(UUID.randomUUID().toString().toLowerCase(Locale.ROOT));
        fVar.k(i6.i0.f7006a.e(str));
        fVar.o(str);
        fVar.p(str2);
        fVar.m(str3);
        fVar.i(System.currentTimeMillis());
        fVar.n(fVar.a());
        ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.j3
            @Override // java.util.concurrent.Callable
            public final Object call() {
                Boolean valueOf;
                valueOf = Boolean.valueOf(pa.r.i().k(v9.f.this));
                return valueOf;
            }
        }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(s6Var.b1()))).a(new a7.e() { // from class: c8.k3
            @Override // a7.e
            public final void accept(Object obj) {
                s6.U5(s6.this, (Boolean) obj);
            }
        }, new x7.g0());
    }

    public static /* synthetic */ x.k0 W5(s6 s6Var, View view, x.k0 k0Var) {
        s6Var.getClass();
        int f10 = k0.m.f() | k0.m.b() | k0.m.c();
        k0.b bVar = new k0.b(k0Var);
        r.f fVar = r.f.f10595e;
        x.k0 a10 = bVar.b(f10, fVar).e(k0.m.c(), false).a();
        z8.l3.s(k0Var);
        if (!z8.l3.i(k0Var, view)) {
            s6Var.x8(view, k0Var, true);
            return a10;
        }
        r.f f11 = k0Var.f(k0.m.b());
        if (fVar.equals(f11)) {
            s6Var.x8(view, k0Var, false);
            return a10;
        }
        if (!s6Var.f2749n0.K1() && s6Var.f2745k1) {
            if (Resources.getSystem().getConfiguration().orientation == 2) {
                view.setPadding(f11.f10596a, 0, f11.f10598c, 0);
            } else {
                view.setPadding(0, f11.f10597b, 0, f11.f10599d);
            }
            s6Var.f2771y0.setPadding(0, 0, 0, 0);
            s6Var.f2767w0.setPadding(0, 0, 0, 0);
            s6Var.f2763u0.setPadding(0, 0, 0, 0);
            return a10;
        }
        x.c e10 = k0Var.e();
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        if (e10 != null && measuredWidth > 0 && measuredHeight > 0) {
            r.f f12 = k0Var.f(k0.m.c());
            List<Rect> a11 = e10.a();
            int[] iArr = {0, 0, 0, 0};
            int[] iArr2 = {0, 0, 0, 0};
            int h10 = g6.y.h(view.getContext(), 16.0f);
            for (Rect rect : a11) {
                if (rect.top <= h10) {
                    int i10 = rect.left;
                    int i11 = h10 * 2;
                    if (i10 < i11) {
                        iArr[0] = Math.max(iArr[0], rect.right);
                    } else if (rect.right >= measuredWidth - i11) {
                        iArr[2] = Math.max(iArr[2], measuredWidth - i10);
                    }
                    iArr[1] = Math.max(iArr[1], rect.bottom);
                } else if (f12.f10599d <= 0 && rect.bottom >= measuredHeight - h10) {
                    int i12 = rect.left;
                    int i13 = h10 * 2;
                    if (i12 < i13) {
                        iArr2[0] = Math.max(iArr2[0], rect.right);
                    } else if (rect.right >= measuredWidth - i13) {
                        iArr2[2] = Math.max(iArr2[2], measuredWidth - i12);
                    }
                    iArr2[3] = Math.max(iArr2[3], measuredHeight - rect.top);
                }
            }
            if (!s6Var.f2736b1 || s6Var.A0 == null || (s6Var.W0 != 1 ? iArr2[3] >= (s6Var.f2767w0.getMeasuredHeight() / 2) * 3 : iArr[1] >= (s6Var.f2771y0.getMeasuredHeight() / 2) * 3)) {
                s6Var.f2771y0.setPadding(iArr[0], 0, iArr[2], 0);
                s6Var.f2767w0.setPadding(iArr2[0], 0, iArr2[2], 0);
                s6Var.f2763u0.setPadding(0, 0, 0, 0);
            } else {
                s6Var.f2771y0.setPadding(0, 0, 0, 0);
                s6Var.f2767w0.setPadding(0, 0, 0, 0);
                if (s6Var.W0 == 1) {
                    s6Var.f2763u0.setPadding(iArr[0], 0, iArr[2], 0);
                } else {
                    s6Var.f2763u0.setPadding(iArr2[0], 0, iArr2[2], 0);
                }
            }
            view.setPadding(0, 0, 0, 0);
        }
        return a10;
    }

    public static /* synthetic */ void X2(s6 s6Var, String str, String str2) {
        int i10;
        s6Var.getClass();
        if (str2.length() <= 0 || !TextUtils.isDigitsOnly(str2)) {
            s6Var.S9(0, 0, str);
            return;
        }
        try {
            i10 = Integer.parseInt(str2);
        } catch (Exception unused) {
            i10 = 0;
        }
        int i11 = i10 & 63;
        int i12 = i10 >> 6;
        if (i12 > 0) {
            r1 = ((s6Var.f2773z0.getHeight() - g6.y.h(s6Var.I(), i12)) - (s6Var.f2771y0.getVisibility() == 0 ? s6Var.f2771y0.getHeight() : 0)) + g6.f.d(s6Var.I(), x7.n.B) + g6.y.h(s6Var.I(), 4.0f);
        }
        s6Var.S9(i11, r1, str);
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x0023, code lost:
    
        if (r5.d() != false) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x0036, code lost:
    
        r2 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0034, code lost:
    
        if (g6.y.C(r4 ? r7.f2749n0.c0() : r1) != false) goto L19;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static /* synthetic */ void Y2(s6 s6Var, mark.via.common.widget.m mVar) {
        boolean d10 = s6Var.f2749n0.d();
        int i10 = s6Var.U0;
        boolean z10 = false;
        boolean z11 = i10 == 0;
        i9.a E2 = s6Var.f2749n0.E2();
        if (!d10) {
            if (!z11 || !E2.c()) {
            }
        }
        Context I = s6Var.I();
        int i11 = R.color.white;
        int b10 = g6.f.b(I, d10 ? x7.m.f12809h : z10 ? x7.m.f12808g : R.color.white);
        Context I2 = s6Var.I();
        if (d10) {
            i11 = x7.m.f12806e;
        } else if (z10) {
            i11 = x7.m.f12805d;
        }
        mVar.l(b10, g6.f.b(I2, i11));
        mVar.setBackgroundColor(i10);
    }

    public static /* synthetic */ void Y3(s6 s6Var, String str, Bundle bundle) {
        s6Var.getClass();
        if (bundle.getString(Name.MARK) != null) {
            s6Var.f2747m0.y1();
        }
        s6Var.L0().x("bookmarkDialogResult2");
    }

    public static /* synthetic */ void Y4(s6 s6Var, List list, View view, k.p pVar) {
        int k10 = s6Var.k() + 1;
        int size = list.size();
        int i10 = 0;
        while (i10 < size) {
            s6Var.f2747m0.g1((String) list.get(i10), i10 == size + (-1), k10);
            i10++;
            k10++;
        }
    }

    public static /* synthetic */ void Z3(final s6 s6Var, Boolean bool) {
        s6Var.getClass();
        if (bool.booleanValue()) {
            g6.n.r(s6Var.j0(), x7.u.f13332vb, x7.u.yh, new View.OnClickListener() { // from class: c8.m2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.this.Y9();
                }
            });
        }
    }

    public static /* synthetic */ void Z4(s6 s6Var) {
        s6Var.getClass();
        new pb().g(s6Var.f2759s0).b(s6Var.C8()).e(s6Var.J1).c(!s6Var.f2745k1 && s6Var.f2749n0.A1()).f(!s6Var.f2745k1).d();
    }

    public static /* synthetic */ void Z5(final s6 s6Var, String str, String str2, int i10, int i11, int i12, String str3, String str4, AdapterView adapterView, View view, int i13, long j10) {
        final String i14;
        s6Var.getClass();
        int i15 = (int) j10;
        switch (i15) {
            case 0:
            case 1:
                s6Var.f2747m0.i1(str, i15 == 1);
                break;
            case 2:
                s6Var.f2747m0.k1(str2, true);
                break;
            case 3:
                g6.n.a(s6Var.I(), i10 == 6 ? str.substring(str.indexOf("://") + 3) : str, x7.u.ig);
                break;
            case 6:
                s6Var.xa(str2);
                break;
            case 7:
                s6Var.Ca(str2, i11, i12);
                break;
            case 8:
                s6Var.p8();
                break;
            case 9:
                s6Var.j8(str);
                break;
            case 10:
                if (s6Var.f2747m0.l0(str)) {
                    w9.n.e().w(true);
                    g6.n.q(s6Var.I(), x7.u.f13373z0);
                    break;
                }
                break;
            case 11:
                if (s6Var.f2747m0.A0(str)) {
                    w9.n.e().s(true);
                    s6Var.f2747m0.y1();
                    break;
                }
                break;
            case 12:
            case 13:
                if (z8.w2.t(str)) {
                    String substring = str.substring(9);
                    try {
                        substring = URLDecoder.decode(str.substring(9), "utf-8");
                    } catch (UnsupportedEncodingException unused) {
                    }
                    o9.a j11 = pa.r.d().j(substring);
                    if (j11 != null) {
                        i14 = j11.b();
                    }
                    i14 = null;
                } else {
                    if (z8.w2.p(str)) {
                        i14 = z8.w2.i(str);
                    }
                    i14 = null;
                }
                if (i14 != null) {
                    if (i15 != 12) {
                        w5.k.l(s6Var.I()).d0(x7.u.f13346x).J(s6Var.Y0(x7.u.f13119g3, i14)).V(x7.u.f13346x, new k.m() { // from class: c8.u2
                            @Override // w5.k.m
                            public final void a(View view2, k.p pVar) {
                                s6.N3(s6.this, i14, view2, pVar);
                            }
                        }).N(R.string.cancel, null).f0();
                        break;
                    } else {
                        s6Var.L0().y1(a8.d0.f155w0, s6Var, new androidx.fragment.app.i0() { // from class: c8.t2
                            @Override // androidx.fragment.app.i0
                            public final void a(String str5, Bundle bundle) {
                                s6.this.L0().x(a8.d0.f155w0);
                            }
                        });
                        g6.i.h(s6Var, a8.d0.class, a8.d0.q3(i14, null, true));
                        break;
                    }
                }
                break;
            case 14:
                s6Var.m8(str);
                break;
            case 15:
                Context I = s6Var.I();
                final ua uaVar = s6Var.f2747m0;
                Objects.requireNonNull(uaVar);
                t9.a.a(I, str, new Runnable() { // from class: c8.v2
                    @Override // java.lang.Runnable
                    public final void run() {
                        ua.this.y1();
                    }
                });
                break;
            case 16:
                t9.e.f(s6Var.I(), str);
                s6Var.f2747m0.y1();
                break;
            case 17:
                Context I2 = s6Var.I();
                final ua uaVar2 = s6Var.f2747m0;
                Objects.requireNonNull(uaVar2);
                t9.e.e(I2, new Runnable() { // from class: c8.v2
                    @Override // java.lang.Runnable
                    public final void run() {
                        ua.this.y1();
                    }
                });
                break;
            case 18:
                String str5 = str.substring(7, str.lastIndexOf(47) + 1) + Uri.decode(str.substring(str.lastIndexOf("/") + 1));
                if (!z8.c1.g(str5)) {
                    g6.n.s(s6Var.I(), s6Var.R0().getString(x7.u.f13147i3) + str5);
                    break;
                } else {
                    s6Var.f2747m0.y1();
                    break;
                }
            case 19:
                s6Var.N7(str, s6Var.F8(str));
                break;
            case 20:
                s6Var.Xa(new e.b().j(str).k(s6Var.f2749n0.H1()).c("attachment").d(-1L).b());
                break;
            case 21:
                g6.n.e(s6Var.I(), x7.u.f13359y, x7.u.f13350x3, new k.m() { // from class: c8.x2
                    @Override // w5.k.m
                    public final void a(View view2, k.p pVar) {
                        s6.this.f2747m0.t0();
                    }
                });
                break;
            case 22:
                StringBuilder sb2 = new StringBuilder();
                String F8 = s6Var.F8(str3);
                if (F8 != null && !F8.isEmpty()) {
                    sb2.append(s6Var.X0(x7.u.O9));
                    sb2.append("\n");
                    sb2.append(F8);
                }
                if (str3 != null && !str3.isEmpty()) {
                    if (sb2.length() > 0) {
                        sb2.append("\n\n");
                    }
                    sb2.append(s6Var.X0(x7.u.P9));
                    sb2.append("\n");
                    sb2.append(str3);
                }
                if (str != null && !str.isEmpty()) {
                    if (sb2.length() > 0) {
                        sb2.append("\n\n");
                    }
                    sb2.append(s6Var.X0(x7.u.N9));
                    sb2.append("\n");
                    sb2.append(str);
                }
                g6.n.l(s6Var.I(), x7.u.S, sb2.toString());
                break;
            case 23:
                s6Var.q9();
                break;
            case 24:
            case 25:
                if (i15 == 24) {
                    s6Var.f2747m0.j0(str);
                } else {
                    s6Var.f2747m0.A1(str);
                }
                g6.n.s(s6Var.I(), s6Var.Y0(i15 == 24 ? x7.u.f13309u1 : x7.u.Ig, i6.i0.f7006a.f(str)));
                break;
            case 26:
            case 27:
                if (i15 == 26) {
                    s6Var.f2747m0.k0(str);
                } else {
                    s6Var.f2747m0.B1(str);
                }
                g6.n.s(s6Var.I(), s6Var.Y0(i15 == 26 ? x7.u.f13309u1 : x7.u.Ig, str.substring(str.indexOf("://") + 3)));
                break;
            case 29:
                if (str4 != null) {
                    g6.n.a(s6Var.I(), str4.trim(), x7.u.hg);
                    break;
                }
                break;
            case 31:
                z8.f1.k(s6Var.I(), str);
                break;
            case 32:
                s6Var.R9(str);
                break;
            case 33:
                s6Var.Sa(str2);
                break;
            case 34:
                s6Var.Ba(str2);
                break;
            case 35:
                s6Var.y8(i11, i12);
                break;
            case 36:
                s6Var.o9(i11, i12, str, str2, str4, true);
                break;
            case 37:
                g6.i.g(s6Var, i8.w.class);
                break;
            case 38:
                s6Var.g8(str2);
                break;
        }
    }

    public static /* synthetic */ void a4(s6 s6Var, t4.b bVar, String str, String str2) {
        if (s6Var.C8() == null) {
            return;
        }
        s4.b.g(bVar, s6Var.Q0.a().b(s6Var.Q0.c(), str, str2));
    }

    public static /* synthetic */ void a6(s6 s6Var, String str, int i10, x5.a aVar) {
        s6Var.getClass();
        if (!aVar.d()) {
            g6.n.q(s6Var.I(), x7.u.R3);
            return;
        }
        File file = (File) aVar.b();
        if (str != null) {
            s6Var.S0.put(str, file.getAbsolutePath());
        }
        s6Var.L8(str, file, i10);
    }

    public static /* synthetic */ void b3(s6 s6Var, String str, Bundle bundle) {
        s6Var.getClass();
        int i10 = bundle.getInt(Name.MARK, 0);
        int i11 = bundle.getInt("flags", 0);
        if (i10 != 0) {
            if ((i11 & 2) != 0) {
                s6Var.D9(i10, i11);
            } else if ((i11 & 1) != 0) {
                s6Var.C9(i10, i11);
            }
        }
        s6Var.x0().x("menu_result");
    }

    public static /* synthetic */ boolean b4(final s6 s6Var, final String str, final Intent intent, View view) {
        s6Var.getClass();
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        w5.k.l(s6Var.I()).d0(x7.u.f13083d9).J(str).V(x7.u.f13055b9, new k.m() { // from class: c8.q2
            @Override // w5.k.m
            public final void a(View view2, k.p pVar) {
                s6.o4(s6.this, intent, view2, pVar);
            }
        }).N(R.string.cancel, null).R(R.string.copy, new View.OnClickListener() { // from class: c8.r2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                g6.n.a(s6.this.I(), str, x7.u.ig);
            }
        }).f0();
        return true;
    }

    public static /* synthetic */ void b5(final s6 s6Var, final String str, String str2, final String str3, x5.a aVar) {
        s6Var.getClass();
        if (!aVar.d()) {
            s6Var.L7(str, str2, str3);
        } else {
            if (str3.equals(((v9.f) aVar.b()).e())) {
                return;
            }
            final v9.f fVar = (v9.f) aVar.b();
            w5.k.l(s6Var.I()).d0(x7.u.Ug).J(s6Var.Y0(x7.u.Vg, i6.i0.f7006a.e(str))).V(R.string.ok, new k.m() { // from class: c8.d2
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.f4(s6.this, fVar, str3, str, view, pVar);
                }
            }).N(R.string.cancel, null).f0();
        }
    }

    public static /* synthetic */ j7.f c3(s6 s6Var, String str, String str2, String str3, int i10, String str4) {
        s6Var.getClass();
        b9.g.r3(str, new c9.z(str2, str3, str4), i10).f3(s6Var.x0(), null);
        return null;
    }

    public static /* synthetic */ void c4(s6 s6Var, Integer num) {
        s6Var.getClass();
        if (num.intValue() == 1) {
            s6Var.f2769x0.v(true);
        } else if (num.intValue() == 5) {
            s6Var.r8();
        }
    }

    public static /* synthetic */ String d4(s6 s6Var, Uri uri) {
        s6Var.getClass();
        try {
            InputStream i10 = z8.b1.i(s6Var.I(), uri);
            try {
                Bitmap decodeStream = BitmapFactory.decodeStream(i10);
                String c10 = t5.z.c(decodeStream);
                if (decodeStream != null && !decodeStream.isRecycled()) {
                    decodeStream.recycle();
                }
                if (i10 != null) {
                    i10.close();
                }
                return c10;
            } finally {
            }
        } catch (IOException e10) {
            pc.a.i(e10);
            return "";
        }
    }

    public static /* synthetic */ void d5(s6 s6Var, w.d dVar, View view) {
        s6Var.getClass();
        try {
            s6Var.N2(z8.f1.i(s6Var.I(), (Uri) dVar.f12338a, (String) dVar.f12339b));
        } catch (Exception e10) {
            pc.a.i(e10);
            g6.n.q(s6Var.I(), x7.u.qg);
        }
    }

    public static /* synthetic */ void e5(s6 s6Var, String str, Bundle bundle) {
        s6Var.x0().x("menu_result");
        if (bundle.getInt("action", 0) != 0) {
            g6.i.g(s6Var, a9.o.class);
        }
    }

    public static /* synthetic */ void f4(final s6 s6Var, final v9.f fVar, String str, String str2, View view, k.p pVar) {
        s6Var.getClass();
        fVar.m(str);
        fVar.o(str2);
        fVar.n(System.currentTimeMillis());
        ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.e3
            @Override // java.util.concurrent.Callable
            public final Object call() {
                Boolean valueOf;
                valueOf = Boolean.valueOf(pa.r.i().b(r0.b(), v9.f.this));
                return valueOf;
            }
        }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(s6Var.b1()))).a(new a7.e() { // from class: c8.f3
            @Override // a7.e
            public final void accept(Object obj) {
                s6.N4(s6.this, (Boolean) obj);
            }
        }, new x7.g0());
    }

    public static /* synthetic */ void f5(t4.b bVar, String str, WebView.WebViewTransport webViewTransport, Message message) {
        bVar.setTag(e8.i.f4826d, Boolean.TRUE);
        bVar.setReferer(str);
        webViewTransport.setWebView(bVar);
        message.sendToTarget();
    }

    private void f9() {
        this.f2773z0 = this.f2751o0.f2440e;
        Window window = j0().getWindow();
        if (window != null) {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 29) {
                window.setNavigationBarContrastEnforced(false);
            }
            if (i10 >= 21) {
                window.setStatusBarColor(0);
                window.setNavigationBarColor(0);
                if (i10 >= 28) {
                    window.setNavigationBarDividerColor(0);
                }
            }
        }
        this.f2751o0.f2443l.setOnClickListener(this.F1);
        f8 f8Var = this.f2751o0;
        this.f2771y0 = f8Var.f2445n;
        this.f2767w0 = f8Var.f2446o;
        this.f2753p0 = f8Var.f2441j;
        this.f2755q0 = f8Var.f2442k;
        d9();
        e9();
    }

    public static /* synthetic */ void g3(s6 s6Var, FragmentManager fragmentManager, Fragment fragment) {
        if (fragment instanceof f8.l0) {
            s6Var.G9((f8.l0) fragment);
            return;
        }
        if (fragment instanceof f8.h) {
            s6Var.v9((f8.h) fragment);
            return;
        }
        if (fragment instanceof mark.via.download.m) {
            s6Var.t9((mark.via.download.m) fragment);
            return;
        }
        if (fragment instanceof ua.y) {
            s6Var.E9((ua.y) fragment);
            return;
        }
        if (fragment instanceof f8.q) {
            s6Var.B9((f8.q) fragment);
            return;
        }
        if (fragment instanceof f8.w) {
            s6Var.F9((f8.w) fragment);
        } else if (fragment instanceof i8.k) {
            s6Var.s9((i8.k) fragment);
        } else {
            s6Var.getClass();
        }
    }

    public static /* synthetic */ void g4(WeakReference weakReference, Integer num) {
        i8.k kVar = (i8.k) weakReference.get();
        if (kVar == null || !kVar.g1()) {
            return;
        }
        kVar.y3(num.intValue());
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v4, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r4v5 */
    /* JADX WARN: Type inference failed for: r4v7, types: [java.io.Closeable] */
    public static /* synthetic */ x5.a g5(s6 s6Var, String str, String str2) {
        Throwable th;
        FileOutputStream fileOutputStream;
        s6Var.getClass();
        String b10 = l5.c.b(l5.a.d(str));
        StringBuilder sb2 = new StringBuilder();
        if (str2 == null) {
            str2 = str;
        }
        sb2.append(z8.v0.g(str2));
        sb2.append(".");
        if (b10 == null) {
            b10 = "png";
        }
        sb2.append(b10);
        ?? sb3 = sb2.toString();
        File file = new File(z8.c1.k(s6Var.I(), "download", sb3));
        try {
            try {
                fileOutputStream = new FileOutputStream(file);
                try {
                } catch (IOException e10) {
                    e = e10;
                    pc.a.i(e);
                    g6.j.a(fileOutputStream);
                    return x5.a.f(null);
                }
            } catch (Throwable th2) {
                th = th2;
                g6.j.a(sb3);
                throw th;
            }
        } catch (IOException e11) {
            e = e11;
            fileOutputStream = null;
        } catch (Throwable th3) {
            sb3 = 0;
            th = th3;
            g6.j.a(sb3);
            throw th;
        }
        if (l5.a.h(str, fileOutputStream)) {
            x5.a f10 = x5.a.f(file);
            g6.j.a(fileOutputStream);
            return f10;
        }
        file.delete();
        g6.j.a(fileOutputStream);
        return x5.a.f(null);
    }

    public static /* synthetic */ void g6(s6 s6Var, String str, String str2, Bundle bundle) {
        s6Var.getClass();
        int i10 = bundle.getInt("changed", 0);
        if ((i10 & 2) != 0) {
            s6Var.bb(true, i10);
        } else if ((i10 & 1) != 0) {
            s6Var.f2747m0.v1(str);
        }
        s6Var.L0().x("result");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void gb() {
        x0().y1("passresult", this, new androidx.fragment.app.i0() { // from class: c8.b0
            @Override // androidx.fragment.app.i0
            public final void a(String str, Bundle bundle) {
                s6.L5(s6.this, str, bundle);
            }
        });
        va.c0.v3(i6.i0.f7006a.e(G8())).f3(x0(), va.c0.class.getSimpleName());
    }

    public static /* synthetic */ void h4(s6 s6Var, HttpAuthHandler httpAuthHandler, String str, String str2, String str3, Bundle bundle) {
        s6Var.getClass();
        String string = bundle.getString("username");
        String string2 = bundle.getString("password");
        if (g6.p.f(string) || g6.p.f(string2)) {
            httpAuthHandler.cancel();
        } else {
            httpAuthHandler.proceed(string, string2);
            s6Var.wa(str, string, string2);
            s6Var.T7(str2, string, string2);
        }
        s6Var.L0().x("url");
    }

    public static /* synthetic */ void i3(WeakReference weakReference, Integer num) {
        f8.w wVar = (f8.w) weakReference.get();
        if (wVar == null || !wVar.g1()) {
            return;
        }
        wVar.j3(num.intValue());
    }

    public static /* synthetic */ j7.f i4(s6 s6Var, Boolean bool) {
        s6Var.getClass();
        if (!bool.booleanValue()) {
            return null;
        }
        s6Var.S7();
        return null;
    }

    public static /* synthetic */ List i5(s6 s6Var) {
        int[] p10 = g6.p.p(g6.p.m(s6Var.f2749n0.C()), ',');
        int I1 = s6Var.f2749n0.I1();
        List e10 = z8.v2.e(s6Var.I());
        for (int size = e10.size() - 1; size >= 0; size--) {
            int d10 = ((ja.c) e10.get(size)).d();
            if (I1 != d10 && g6.a.b(p10, d10)) {
                e10.remove(size);
            }
        }
        return e10;
    }

    public static /* synthetic */ void i6(s6 s6Var, androidx.lifecycle.h hVar, Lifecycle.Event event) {
        s6Var.getClass();
        if (event == Lifecycle.Event.ON_DESTROY) {
            f8 f8Var = s6Var.f2751o0;
            if (f8Var != null) {
                f8Var.setBlurEnabled(false);
                s6Var.f2751o0.setDescendantFocusability(262144);
            }
            if (s6Var.B0 != null) {
                s6Var.Ra(true);
            }
        }
    }

    public static /* synthetic */ void j3(s6 s6Var, String str, Bundle bundle) {
        r4.a d10 = s6Var.d();
        if (d10 != null && bundle.containsKey("qrcode")) {
            String string = bundle.getString("qrcode", "");
            i6.i0 i0Var = i6.i0.f7006a;
            if (i0Var.t(string)) {
                String v10 = i0Var.v(string, s6Var.f2749n0.X0());
                if (i0Var.s(v10) || i0Var.l(v10) || i0Var.k(v10)) {
                    d10.v(v10);
                }
            }
            d10.v(i0Var.a(string, s6Var.X0(x7.u.f13357xa)));
        }
        s6Var.L0().x("qrcode");
    }

    public static /* synthetic */ x5.a j4(g5.c cVar, File file, m5.j jVar) {
        if (jVar.b()) {
            cVar.P(100);
            return x5.a.f(file);
        }
        cVar.P(200);
        if (jVar.a() != null) {
            cVar.A(jVar.a().c());
            cVar.B(jVar.a().d());
            mark.via.download.i1.e(cVar);
            file.delete();
        }
        return x5.a.f(null);
    }

    public static /* synthetic */ w.d j5(s6 s6Var, mark.via.download.e eVar, String str) {
        s6Var.getClass();
        g5.c cVar = new g5.c();
        cVar.J(eVar.d());
        cVar.K(eVar.f() == null ? str : eVar.f());
        cVar.S(eVar.h());
        cVar.N(true);
        cVar.I(eVar.e());
        cVar.Q(eVar.c());
        cVar.P(90);
        if (URLUtil.isNetworkUrl(cVar.t())) {
            cVar.x(8);
            HashMap hashMap = new HashMap();
            if (!g6.p.f(eVar.i())) {
                hashMap.put("User-Agent", eVar.i());
            }
            if (!g6.p.f(eVar.g())) {
                hashMap.put("Referer", eVar.g());
            }
            if (!g6.p.f(eVar.a())) {
                hashMap.put("Authorization", eVar.a());
            }
            if (!hashMap.isEmpty()) {
                cVar.G(hashMap);
            }
        } else {
            cVar.x(1);
        }
        return w.d.a(Integer.valueOf(mark.via.download.i1.h(s6Var.I(), cVar, str)), cVar);
    }

    public static /* synthetic */ void k4(s6 s6Var, Throwable th) {
        s6Var.getClass();
        pc.a.d(th);
        g6.n.g(s6Var.I(), "Download error", th.toString(), null);
    }

    public static /* synthetic */ void k6(s6 s6Var, x5.a aVar) {
        if (s6Var.C0 == null) {
            return;
        }
        if (!aVar.d()) {
            s6Var.Bb(false);
            return;
        }
        s6Var.C0.setPassList((List) aVar.c());
        if (s6Var.C0.getVisibility() == 0) {
            return;
        }
        s6Var.C0.setAlpha(0.0f);
        s6Var.C0.setVisibility(0);
        x.r.c(s6Var.C0).a(1.0f).d(150L).f();
    }

    public static /* synthetic */ void l3(final s6 s6Var, final WeakReference weakReference) {
        s6Var.getClass();
        if (((t4.b) weakReference.get()) == null) {
            return;
        }
        s6Var.U7(new k8.o() { // from class: c8.w
            @Override // k8.o
            public final void a(Object obj) {
                s6.M4(s6.this, weakReference, (Integer) obj);
            }
        });
    }

    public static /* synthetic */ void l5(s6 s6Var, Map map, AdapterView adapterView, View view, int i10, long j10) {
        s6Var.getClass();
        int i11 = (int) j10;
        PendingIntent pendingIntent = (PendingIntent) map.get(Integer.valueOf(i11));
        if (pendingIntent != null) {
            s6Var.Ha(pendingIntent);
        }
        String G8 = s6Var.G8();
        switch (i11) {
            case 990:
                if (G8 != null && !G8.isEmpty()) {
                    z8.f1.k(s6Var.I(), G8);
                    break;
                }
                break;
            case 992:
                if (G8 != null && !G8.isEmpty()) {
                    g6.n.a(s6Var.I(), G8, x7.u.ig);
                    break;
                }
                break;
            case 993:
                s6Var.fa(14);
                break;
            case 994:
                s6Var.fa(6);
                break;
            case 995:
                if (G8 != null && !G8.isEmpty()) {
                    z8.b0.P(s6Var.I(), G8);
                    s6Var.j0().finish();
                    break;
                }
                break;
            case 996:
                s6Var.fa(15);
                break;
            case 997:
                if (G8 != null && !G8.isEmpty()) {
                    s6Var.jb(G8);
                    break;
                }
                break;
        }
    }

    public static /* synthetic */ boolean l6(s6 s6Var, String[] strArr, AdapterView adapterView, View view, int i10, long j10) {
        g6.n.a(s6Var.I(), strArr[i10], x7.u.ig);
        return true;
    }

    public static /* synthetic */ void m3(final s6 s6Var, String str, String str2, String str3, List list, int i10) {
        s6Var.getClass();
        j8.t tVar = new j8.t(str, str2, str3, list, i10);
        String i11 = s6Var.G1.i(tVar);
        if (i11 != null) {
            s6Var.f2743i1 = i11;
            j8.e.b(s6Var.I(), i11);
            g6.n.r(s6Var.I(), x7.u.bd, x7.u.yh, new View.OnClickListener() { // from class: c8.x0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.this.V9();
                }
            });
            s6Var.ib(tVar, false);
        }
    }

    public static /* synthetic */ void m5(ua.y yVar, String str) {
        if ("null".equals(str)) {
            return;
        }
        if (str.length() >= 2) {
            str = str.substring(1, str.length() - 1).replace("\\\"", "\"");
        }
        yVar.n3(str);
    }

    public static /* synthetic */ boolean m6(s6 s6Var, View view, DragEvent dragEvent) {
        s6Var.getClass();
        int action = dragEvent.getAction();
        if (action == 3) {
            x.r.c(view).a(1.0f).d(180L).f();
            return s6Var.K8(dragEvent.getClipData());
        }
        if (action != 4) {
            if (action == 5) {
                x.r.c(view).a(0.3f).d(100L).f();
                return true;
            }
            if (action != 6) {
                return true;
            }
        }
        x.r.c(view).a(1.0f).d(100L).f();
        return true;
    }

    public static /* synthetic */ void n5(s6 s6Var, String str, View view, k.p pVar) {
        s6Var.getClass();
        s6Var.f2747m0.i1(i6.i0.f7006a.v(str, s6Var.f2749n0.X0()), true);
    }

    public static /* synthetic */ void n6(s6 s6Var, int i10, AdapterView adapterView, View view, int i11, long j10) {
        if (i11 == i10) {
            s6Var.getClass();
            return;
        }
        s6Var.f2749n0.O0(i11 + 1);
        int i02 = s6Var.f2749n0.i0();
        z8.n3.i(s6Var.I(), i02 != 2 ? i02 != 3 ? i02 != 4 ? 2 : 0 : 1 : 10);
        g6.n.s(s6Var.I(), s6Var.Y0(x7.u.f13221n7, s6Var.X0(x7.u.I9), g6.e.c(s6Var.I(), x7.j.f12781g, i11)));
    }

    public static /* synthetic */ void o4(s6 s6Var, Intent intent, View view, k.p pVar) {
        s6Var.getClass();
        try {
            s6Var.N2(intent);
        } catch (Exception unused) {
            g6.n.q(s6Var.I(), x7.u.qg);
        }
    }

    public static /* synthetic */ void o5(s6 s6Var, x5.a aVar) {
        s6Var.getClass();
        s6Var.M9(aVar.d() ? ((o9.a) aVar.b()).b() : null);
    }

    public static /* synthetic */ void p3(s6 s6Var, mark.via.download.e eVar, Uri uri, View view, k.p pVar) {
        s6Var.N1 = eVar;
        try {
            s6Var.R1.a(uri);
        } catch (Exception e10) {
            pc.a.i(e10);
        }
    }

    public static /* synthetic */ void p4(s6 s6Var, int i10) {
        if (i10 < 0) {
            s6Var.getClass();
        } else if (i10 < s6Var.i()) {
            s6Var.i8((r4.a) s6Var.c().get(i10));
        }
    }

    public static /* synthetic */ mark.via.common.widget.o0 p6(s6 s6Var, boolean z10, String str, String str2, int i10, int i11) {
        Bitmap c10;
        s6Var.getClass();
        if (z10) {
            c10 = BitmapFactory.decodeFile(str);
        } else {
            c10 = z8.i.c(str2, i10, i11);
            pc.a.a("using file does not exists, load from original picture", new Object[0]);
        }
        if (c10 == null) {
            return null;
        }
        return new mark.via.common.widget.o0(s6Var.R0(), c10);
    }

    public static /* synthetic */ void q5(s6 s6Var, String str, AdapterView adapterView, View view, int i10, long j10) {
        String str2;
        s6Var.getClass();
        switch ((int) j10) {
            case 2:
                str2 = "https://lens.google.com/uploadbyurl?url=";
                break;
            case 3:
                str2 = "https://www.bing.com/images/search?view=detailv2&iss=sbi&form=SBIVSP&sbisrc=UrlPaste&q=imgurl:";
                break;
            case 4:
                str2 = "https://tineye.com/search/?url=";
                break;
            case 5:
                str2 = "https://yandex.com/images/touch/search?family=yes&rpt=imageview&url=";
                break;
            case 6:
                str2 = "https://graph.baidu.com/details?isfromtusoupc=1&tn=pc&carousel=0&promotion_name=pc_image_shituindex&extUiData%5bisLogoShow%5d=1&image=";
                break;
            case 7:
                str2 = "https://st.so.com/r?img_url=";
                break;
            case 8:
                str2 = "https://saucenao.com/search.php?db=999&url=";
                break;
            case 9:
                str2 = "https://iqdb.org/?url=";
                break;
            case 10:
                str2 = "https://3d.iqdb.org/?url=";
                break;
            case 11:
                str2 = "https://trace.moe/?url=";
                break;
            case 12:
                str2 = "https://ascii2d.net/search/url/";
                break;
            default:
                str2 = "https://www.google.com/searchbyimage?safe=off&sbisrc=tg&image_url=";
                break;
        }
        s6Var.f2747m0.i1(str2 + Uri.encode(str), true);
    }

    public static /* synthetic */ void r5(s6 s6Var, TextView textView) {
        s6Var.getClass();
        textView.setText(x7.u.Y8);
        textView.setGravity(17);
        textView.setTextSize(0, x8.h.u(s6Var.I()));
        textView.setTextColor(x8.h.q(s6Var.I()));
    }

    public static /* synthetic */ void s3(s6 s6Var, String str, Bundle bundle) {
        s6Var.getClass();
        String string = bundle.getString("input", null);
        if (!TextUtils.isEmpty(string)) {
            if (bundle.getInt("input_action", 0) == 2) {
                s6Var.Ea(bundle.getString("input_query", string), bundle.getInt("input_engine"));
            } else if (string.startsWith("VIA-SWITCH-TAB:")) {
                try {
                    int parseInt = Integer.parseInt(string.substring(15));
                    ua uaVar = s6Var.f2747m0;
                    uaVar.X1(uaVar.F0(parseInt));
                } catch (Exception e10) {
                    e10.printStackTrace();
                }
            } else {
                s6Var.Da(string);
            }
        }
        s6Var.L0().x("input");
    }

    public static /* synthetic */ void s5(s6 s6Var, int i10, String[] strArr, AdapterView adapterView, View view, int i11, long j10) {
        if (i11 == i10) {
            s6Var.getClass();
            return;
        }
        w9.p g22 = s6Var.f2749n0.g2();
        if (i11 == 0) {
            g22.U(false);
            g22.T(true);
        } else if (i11 == 1) {
            g22.U(false);
            g22.T(false);
        } else if (i11 == 2) {
            g22.U(true);
            g22.T(true);
        }
        s6Var.f2749n0.g0(g22);
        s6Var.f2747m0.m1(true);
        g6.n.s(s6Var.I(), strArr[i11]);
    }

    public static /* synthetic */ void t4(s6 s6Var) {
        s6Var.f2761t0.setAlpha(0.0f);
        s6Var.f2761t0.setVisibility(0);
    }

    public static /* synthetic */ void u3(s6 s6Var) {
        mark.via.common.widget.k1 k1Var = s6Var.f2744j1;
        if (k1Var == null) {
            return;
        }
        ViewGroup viewGroup = (ViewGroup) k1Var.getParent();
        if (viewGroup != null) {
            viewGroup.removeView(s6Var.f2744j1);
        }
        s6Var.f2744j1 = null;
    }

    public static /* synthetic */ void u4(WeakReference weakReference) {
        WebView webView = (WebView) weakReference.get();
        if (webView != null) {
            webView.setVisibility(0);
        }
    }

    public static /* synthetic */ void u5(s6 s6Var, int i10) {
        s6Var.getClass();
        pc.a.a("on action: %d", Integer.valueOf(i10));
        if (i10 == 1) {
            j8.e.b(s6Var.I(), s6Var.f2743i1);
            return;
        }
        if (i10 == 2) {
            j8.e.a(s6Var.I(), s6Var.f2743i1);
            return;
        }
        if (i10 != 3) {
            if (i10 != 4) {
                return;
            }
            s6Var.V9();
        } else {
            j8.e.d(s6Var.I());
            s6Var.f2743i1 = null;
            s6Var.ib(null, false);
        }
    }

    public static /* synthetic */ o9.b w4(String str, String str2) {
        o9.b a10 = pa.r.d().a(str);
        if (a10 != null) {
            return a10;
        }
        o9.b bVar = new o9.b();
        bVar.n(str);
        bVar.l(str2);
        return bVar;
    }

    private void w8() {
        if (Build.VERSION.SDK_INT < 21) {
            return;
        }
        x.r.d0(this.f2773z0, new x.m() { // from class: c8.a5
            @Override // x.m
            public final x.k0 a(View view, x.k0 k0Var) {
                return s6.W5(s6.this, view, k0Var);
            }
        });
    }

    public static /* synthetic */ void x3(final s6 s6Var, x5.a aVar) {
        s6Var.getClass();
        if (!aVar.d()) {
            g6.n.q(s6Var.I(), x7.u.qg);
        } else {
            final w.d dVar = (w.d) aVar.b();
            g6.n.r(s6Var.I(), x7.u.f13288s6, x7.u.yh, new View.OnClickListener() { // from class: c8.c0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.d5(s6.this, dVar, view);
                }
            });
        }
    }

    public static /* synthetic */ void y4(s6 s6Var, String[][] strArr, AdapterView adapterView, View view, int i10, long j10) {
        s6Var.getClass();
        String str = strArr[0][i10];
        s6Var.f2749n0.C0(str);
        s6Var.O0.j(str);
        g6.n.s(s6Var.I(), s6Var.Y0(x7.u.f13221n7, s6Var.X0(x7.u.A0), strArr[1][i10]));
        s6Var.R8();
    }

    public static /* synthetic */ void y5(s6 s6Var, List list) {
        s6Var.getClass();
        if (list.size() <= 1) {
            if (s6Var.B0 != null) {
                s6Var.Ra(false);
                return;
            }
            return;
        }
        if (s6Var.B0 == null) {
            s6Var.b9();
        }
        if (s6Var.B0 != null) {
            Collections.sort(list, new ib.n(s6Var.f2749n0.E1()));
            s6Var.B0.m(list, null);
            s6Var.Cb(s6Var.G8());
        }
    }

    public static /* synthetic */ void z5(s6 s6Var, String str, String str2, AdapterView adapterView, View view, int i10, long j10) {
        s6Var.getClass();
        switch ((int) j10) {
            case 1:
            case 2:
            case 3:
                s6Var.f2747m0.i1(j10 == 1 ? i6.f0.f6991a.a(str, str2) : j10 == 2 ? i6.f0.f6991a.d(str, str2) : i6.f0.f6991a.c(str, str2), true);
                break;
            case 4:
                s6Var.f2747m0.a2();
                break;
            case 5:
                s6Var.pb(null);
                break;
            case 6:
                s6Var.f2747m0.b2();
                break;
        }
    }

    @Override // e8.n0.a
    public void A(int i10) {
        int i11 = i10 + 20;
        this.f2751o0.setProgress(i11);
        if (i11 >= 100) {
            this.f2769x0.s(false, u9.d.o(I(), G8()));
        } else {
            this.f2769x0.s(true, false);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View A1(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        pc.a.a("BrowserFragment::onCreateView", new Object[0]);
        long elapsedRealtime = SystemClock.elapsedRealtime();
        f8 f8Var = new f8(I());
        f8Var.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        this.f2751o0 = f8Var;
        pc.a.a("BrowserFragment::onCreateView, cost time: %d", Long.valueOf(SystemClock.elapsedRealtime() - elapsedRealtime));
        return f8Var;
    }

    public SslCertificate A8() {
        r4.a d10 = this.L0.d();
        if (d10 == null) {
            return null;
        }
        return d10.w();
    }

    public boolean A9(int i10, KeyEvent keyEvent) {
        return (i10 == 24 || i10 == 25) && this.f2759s0 == null && this.f2757r0 == null;
    }

    public final void Aa(final Uri uri) {
        if (uri == null) {
            return;
        }
        ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.b2
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return s6.d4(s6.this, uri);
            }
        }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(b1()))).a(new a7.e() { // from class: c8.c2
            @Override // a7.e
            public final void accept(Object obj) {
                s6.F3(s6.this, (String) obj);
            }
        }, new x7.g0());
    }

    public final void Ab() {
        if (i1()) {
            return;
        }
        final String c10 = this.f2749n0.c();
        File file = (c10 == null || c10.isEmpty()) ? null : new File(c10);
        if (file == null || !file.exists()) {
            pc.a.a("no background image, use default color", new Object[0]);
            if (P8()) {
                this.f2751o0.k(g6.e.a(I(), x7.k.f12787b), false);
                this.f2751o0.setWindowBackgroundImage(null);
                zb();
                return;
            }
            return;
        }
        final String b10 = j9.a.b(I());
        File file2 = new File(b10);
        final boolean exists = file2.exists();
        long lastModified = file2.lastModified() + this.f2749n0.E2().a();
        final int s10 = g6.y.s(I());
        final int q10 = g6.y.q(I());
        if (exists && lastModified == this.f2738d1) {
            pc.a.a("init home view, no changed", new Object[0]);
            return;
        }
        this.f2738d1 = lastModified;
        ((autodispose2.m) x6.f.h(new Callable() { // from class: c8.q3
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return s6.p6(s6.this, exists, b10, c10, s10, q10);
            }
        }).n(g7.a.c()).k(w6.b.b()).p(u8.b.a(b1()))).a(new a7.e() { // from class: c8.r3
            @Override // a7.e
            public final void accept(Object obj) {
                s6.A5(s6.this, (mark.via.common.widget.o0) obj);
            }
        }, new x7.c0());
        if (exists) {
            return;
        }
        z8.h.b(new Runnable() { // from class: c8.s3
            @Override // java.lang.Runnable
            public final void run() {
                j9.a.c(s6.this.I(), c10);
            }
        });
    }

    @Override // e8.j.a
    public void B(final boolean z10) {
        if (!this.f2735a1 || z10 == this.H1) {
            return;
        }
        this.H1 = z10;
        this.f2769x0.post(new Runnable() { // from class: c8.j5
            @Override // java.lang.Runnable
            public final void run() {
                s6.this.f2769x0.t(!z10, true);
            }
        });
    }

    @Override // androidx.fragment.app.Fragment
    public void B1() {
        if (this.G1 != null && this.f2743i1 != null) {
            j8.e.d(I());
        }
        this.M0.b(I());
        I().unregisterReceiver(this.D0);
        this.P1.c();
        this.M1.c();
        super.B1();
    }

    public final int B8() {
        ViewGroup viewGroup = this.f2773z0;
        int min = viewGroup == null ? 0 : Math.min(viewGroup.getMeasuredWidth(), this.f2773z0.getMeasuredHeight());
        if (min == 0) {
            min = g6.y.p(I());
        }
        return (!this.Z0 || this.W0 == 0) ? min : Math.min(min - g6.y.h(I(), 96.0f), g6.y.h(I(), 384.0f));
    }

    public final void B9(f8.q qVar) {
        qVar.c3(new i());
    }

    public final void Ba(String str) {
        sa(str, 2);
    }

    public final void Bb(boolean z10) {
        mark.via.common.widget.f fVar = this.C0;
        if (fVar == null) {
            return;
        }
        if (z10) {
            final String G8 = G8();
            ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.o6
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return s6.J4(G8);
                }
            }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(b1()))).a(new a7.e() { // from class: c8.p6
                @Override // a7.e
                public final void accept(Object obj) {
                    s6.k6(s6.this, (x5.a) obj);
                }
            }, new x7.g0());
        } else if (fVar.getVisibility() != 8) {
            x.r.c(this.C0).a(0.0f).i(new Runnable() { // from class: c8.n6
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.C0.setVisibility(8);
                }
            }).d(150L).f();
        }
    }

    @Override // e8.i.a
    public void C(n4.a aVar, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        int a10 = aVar.a();
        if (a10 == e8.i.f4828f) {
            if (u(str)) {
                return;
            }
            Ga(str, false, true);
        } else if (a10 == e8.i.f4829g) {
            C8().k();
            Za(str);
        } else if (a10 == e8.i.f4831i) {
            pb(str);
        }
    }

    public t4.b C8() {
        r4.a d10 = d();
        if (d10 == null) {
            return null;
        }
        return d10.p();
    }

    public final void C9(int i10, int i11) {
        if (i10 != 21) {
            t8.f.a().f(i10);
        }
        switch (i10) {
            case 1:
                boolean z10 = !this.f2749n0.d();
                boolean a10 = g6.q.a(I());
                if (z10 == a10 && Build.VERSION.SDK_INT >= 29) {
                    g6.n.q(I(), x7.u.D5);
                }
                this.f2749n0.R0(z10, a10);
                tb();
                break;
            case 2:
            case 3:
            case 13:
                if (i10 == 13) {
                    Y9();
                    break;
                } else {
                    X9(i10 == 2);
                    break;
                }
            case 4:
                if (!this.O0.i(I())) {
                    Q9();
                    break;
                }
                break;
            case 5:
                Oa();
                break;
            case 6:
                this.f2747m0.S1();
                break;
            case 7:
                J7();
                break;
            case 8:
                w9.p g22 = this.f2749n0.g2();
                boolean l10 = g22.l();
                boolean z11 = !l10;
                g6.n.s(I(), Y0(!l10 ? x7.u.f13053b7 : x7.u.f13039a7, X0(x7.u.T)));
                g22.O(z11);
                this.f2749n0.g0(g22);
                this.f2747m0.m1(true);
                if (!u9.d.m(I(), G8())) {
                    la(z11);
                    break;
                }
                break;
            case 10:
                fa(26);
                break;
            case 11:
                fa(14);
                break;
            case 12:
                fa(19);
                break;
            case 14:
                fa(15);
                break;
            case 15:
                fa(20);
                break;
            case 16:
                this.f2751o0.postDelayed(new Runnable() { // from class: c8.s
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.D5(s6.this);
                    }
                }, 100L);
                break;
            case 17:
                final String[] strArr = {X0(x7.u.f13275r6), X0(x7.u.f13262q6), X0(x7.u.f13248p6)};
                w9.p g23 = this.f2749n0.g2();
                final int i12 = g23.r() ? 2 : g23.q() ? 0 : 1;
                w5.k.l(I()).d0(x7.u.f13301t6).b0(strArr, i12, new AdapterView.OnItemClickListener() { // from class: c8.t
                    @Override // android.widget.AdapterView.OnItemClickListener
                    public final void onItemClick(AdapterView adapterView, View view, int i13, long j10) {
                        s6.s5(s6.this, i12, strArr, adapterView, view, i13, j10);
                    }
                }).f0();
                break;
            case 18:
                this.f2747m0.t1();
                break;
            case 19:
                Pa();
                break;
            case 20:
                this.f2747m0.r1();
                break;
            case 21:
                s8();
                break;
            case 23:
                q9();
                break;
            case 24:
                ka();
                break;
            case 25:
                U9();
                break;
            case 26:
                Z9();
                break;
            case 27:
                boolean D = this.f2749n0.g2().D();
                String G8 = G8();
                if (i6.i0.f7006a.s(G8) && !r9.g.a().e(G8) && sc.c().d().C(G8)) {
                    r1 = true;
                }
                if (!D) {
                    w9.p g24 = this.f2749n0.g2();
                    g24.i0(true);
                    this.f2749n0.g0(g24);
                    if (r1) {
                        ka();
                    }
                    g6.n.q(I(), x7.u.Cb);
                    break;
                } else if (!r1) {
                    g6.i.g(this, sa.d1.class);
                    break;
                } else {
                    R8();
                    jb(G8());
                    break;
                }
                break;
            case 28:
                w9.p g25 = this.f2749n0.g2();
                g25.I(!g25.g());
                this.f2749n0.g0(g25);
                this.f2747m0.l1();
                g6.n.s(I(), Y0(g25.g() ? x7.u.f13053b7 : x7.u.f13039a7, X0(x7.u.f13296t1)));
                break;
            case 29:
                bb(false, 0);
                break;
            case 30:
                final int i02 = this.f2749n0.i0() - 1;
                w5.k.l(I()).d0(x7.u.I9).Z(x7.j.f12781g, i02, new AdapterView.OnItemClickListener() { // from class: c8.u
                    @Override // android.widget.AdapterView.OnItemClickListener
                    public final void onItemClick(AdapterView adapterView, View view, int i13, long j10) {
                        s6.n6(s6.this, i02, adapterView, view, i13, j10);
                    }
                }).f0();
                break;
            case 31:
                z8.h0.e(I(), this.f2749n0, pa.r.m().d(), pa.r.l(), pa.r.f());
                break;
            case 32:
                ia();
                break;
            case 33:
                ja(d());
                break;
            case 34:
                Ia();
                break;
            case 35:
                g6.i.g(this, i8.s.class);
                break;
            case 36:
                if ((i11 & 8) == 0) {
                    r8();
                    break;
                } else {
                    c8();
                    break;
                }
            case 37:
                da(G8());
                break;
            case 38:
                Na(!this.f2749n0.Q0());
                break;
            case 39:
                P9();
                break;
            case 40:
                K7();
                break;
            case 41:
                ma();
                break;
        }
    }

    public final void Ca(final String str, int i10, int i11) {
        boolean z10 = z8.c0.f() || z8.f.h();
        ArrayList arrayList = new ArrayList();
        arrayList.add(new k.l(1, X0(x7.u.R5)));
        arrayList.add(new k.l(2, X0(x7.u.Q5)));
        arrayList.add(new k.l(3, X0(x7.u.f13257q1)));
        arrayList.add(new k.l(4, X0(x7.u.Ef)));
        arrayList.add(new k.l(5, X0(x7.u.Lh)));
        if (z10) {
            arrayList.add(new k.l(6, X0(x7.u.f13243p1)));
            arrayList.add(new k.l(7, X0(x7.u.U5)));
        }
        arrayList.add(new k.l(8, X0(x7.u.f13225nb)));
        arrayList.add(new k.l(9, X0(x7.u.Z6)));
        arrayList.add(new k.l(10, X0(x7.u.Y6)));
        arrayList.add(new k.l(11, X0(x7.u.Hh)));
        arrayList.add(new k.l(12, X0(x7.u.f13117g1)));
        w5.k.l(I()).d0(x7.u.Kb).C(arrayList, new AdapterView.OnItemClickListener() { // from class: c8.z2
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i12, long j10) {
                s6.q5(s6.this, str, adapterView, view, i12, j10);
            }
        }).g0(i10, i11);
    }

    public final void Cb(String str) {
        mark.via.common.widget.m mVar = this.B0;
        if (mVar == null) {
            return;
        }
        boolean z10 = !this.f2745k1 && mVar.n(str);
        if (z10 == (this.B0.getParent() != null)) {
            return;
        }
        if (z10) {
            int i10 = this.B0.getLayoutParams().height;
            this.f2773z0.addView(this.B0, Math.max(this.f2773z0.indexOfChild(this.f2751o0), 0) + 1);
            this.f2753p0.setPadding(0, 0, 0, i10);
        } else {
            this.f2753p0.setPadding(0, 0, 0, 0);
            ViewParent parent = this.B0.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(this.B0);
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void D1() {
        j8.d dVar;
        j8.q qVar = this.G1;
        if (qVar != null && (dVar = this.f2742h1) != null) {
            qVar.d(dVar);
        }
        this.f2753p0.removeAllViews();
        this.L0.h();
        this.f2747m0.o1();
        super.D1();
    }

    public final com.tuyafeng.support.widget.z D8() {
        if (this.U1 == null) {
            com.tuyafeng.support.widget.z zVar = (com.tuyafeng.support.widget.z) new h6.a(new com.tuyafeng.support.widget.z(I()), new RelativeLayout.LayoutParams(-1, -2)).o(g6.y.l()).V(new a.InterfaceC0077a() { // from class: c8.a4
                @Override // h6.a.InterfaceC0077a
                public final void a(Object obj) {
                    ((com.tuyafeng.support.widget.z) obj).setTitle(s6.this.X0(x7.u.Qg));
                }
            }).l();
            Bundle w02 = w0();
            if (w02 != null) {
                Bitmap bitmap = (Bitmap) g6.d.a(w02, "android.support.customtabs.extra.CLOSE_BUTTON_ICON", Bitmap.class);
                zVar.l(bitmap != null ? new BitmapDrawable(R0(), bitmap) : lb.b.a(I(), x7.o.f12914z, x7.u.Nd), X0(x7.u.f13342w8), new View.OnClickListener() { // from class: c8.b4
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        s6.this.j0().finish();
                    }
                });
                Bundle bundle = w02.getBundle("android.support.customtabs.extra.ACTION_BUTTON_BUNDLE");
                if (bundle != null) {
                    Bitmap bitmap2 = (Bitmap) g6.d.a(bundle, "android.support.customtabs.customaction.ICON", Bitmap.class);
                    String string = bundle.getString("android.support.customtabs.customaction.DESCRIPTION");
                    final PendingIntent pendingIntent = (PendingIntent) g6.d.a(bundle, "android.support.customtabs.customaction.PENDING_INTENT", PendingIntent.class);
                    zVar.c(new z.b(2, 0, bitmap2 == null ? null : new BitmapDrawable(R0(), bitmap2), string), new View.OnClickListener() { // from class: c8.c4
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            s6.this.Ha(pendingIntent);
                        }
                    });
                } else {
                    zVar.c(new z.b(990, 0, lb.b.a(I(), x7.o.f12880n1, x7.u.mf), X0(x7.u.f13074d0)), new View.OnClickListener() { // from class: c8.d4
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            s6.T4(s6.this, view);
                        }
                    });
                }
                zVar.c(new z.b(991, 0, lb.b.a(I(), x7.o.K0, x7.u.Ve), X0(x7.u.f13250p8)), new View.OnClickListener() { // from class: c8.e4
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        s6.this.Va(view);
                    }
                });
            }
            this.U1 = zVar;
        }
        return this.U1;
    }

    public final void D9(int i10, int i11) {
        if (i10 == 1) {
            g6.i.g(this, hb.p4.class);
            return;
        }
        if (i10 == 2) {
            K9();
            return;
        }
        if (i10 == 3) {
            this.f2747m0.s1(3, null);
            return;
        }
        if (i10 == 4) {
            final String[][] d10 = this.O0.d(j0());
            String C2 = this.f2749n0.C2();
            int i12 = 0;
            if (C2 != null) {
                int length = d10[0].length;
                int i13 = 0;
                for (int i14 = 0; i14 < length; i14++) {
                    if (C2.equals(d10[0][i14])) {
                        i13 = i14;
                    }
                }
                i12 = i13;
            }
            w5.k.l(I()).d0(x7.u.A0).b0(d10[1], i12, new AdapterView.OnItemClickListener() { // from class: c8.l6
                @Override // android.widget.AdapterView.OnItemClickListener
                public final void onItemClick(AdapterView adapterView, View view, int i15, long j10) {
                    s6.y4(s6.this, d10, adapterView, view, i15, j10);
                }
            }).f0();
            return;
        }
        if (i10 == 14) {
            ob(true);
            return;
        }
        if (i10 == 16) {
            g6.i.g(this, hb.l7.class);
            return;
        }
        if (i10 != 23) {
            if (i10 == 33) {
                V9();
                return;
            }
            if (i10 == 36) {
                if ((i11 & 8) != 0) {
                    mb();
                    return;
                } else {
                    g6.i.g(this, hb.o5.class);
                    return;
                }
            }
            if (i10 == 39) {
                g6.i.g(this, a9.o.class);
                return;
            }
            if (i10 == 19) {
                g6.i.g(this, hb.w7.class);
                return;
            }
            if (i10 != 20) {
                switch (i10) {
                    case 6:
                        da(G8());
                        break;
                    case 7:
                        Ia();
                        break;
                    case 8:
                        Pa();
                        break;
                    case 9:
                        this.f2747m0.t1();
                        break;
                    case 10:
                        g6.i.g(this, i8.s.class);
                        break;
                    default:
                        switch (i10) {
                            case 26:
                                g6.i.g(this, jb.y4.class);
                                break;
                            case 27:
                                g6.i.g(this, sa.d1.class);
                                break;
                            case 28:
                                g6.i.g(this, z7.d.class);
                                break;
                            case 29:
                                g6.i.g(this, jb.k5.class);
                                break;
                        }
                }
                return;
            }
        }
        g6.i.g(this, z7.v.class);
    }

    public final void Da(String str) {
        Fa(str, false);
    }

    public final void Db(int i10) {
        if (i10 == 0 || i10 == 3) {
            this.f2765v0.k();
        } else {
            this.f2765v0.f(this.f2769x0);
        }
    }

    @Override // e8.i.a
    public boolean E(View view, MotionEvent motionEvent) {
        boolean z10 = false;
        if (view == null) {
            return false;
        }
        if (this.f2768w1 && ((t4.b) view).l()) {
            z10 = true;
        }
        this.f2766v1 = z10;
        if (this.f2764u1 == null) {
            this.f2764u1 = new mark.via.common.widget.v0().e(this.f2751o0.f2447p).d(new t());
        }
        if (!this.f2745k1) {
            this.N0.onTouchEvent(motionEvent);
        }
        return this.f2764u1.b(view, motionEvent);
    }

    @Override // androidx.fragment.app.Fragment
    public void E1() {
        I().unregisterComponentCallbacks(this);
        super.E1();
    }

    public final String E8() {
        r4.a d10 = this.L0.d();
        if (d10 == null) {
            return null;
        }
        return d10.getTitle();
    }

    public final void E9(final ua.y yVar) {
        final t4.b C8 = C8();
        if (C8 != null) {
            C8.evaluateJavascript(this.Q0.a().c(this.Q0.c()), new ValueCallback() { // from class: c8.k5
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    s6.m5(ua.y.this, (String) obj);
                }
            });
            yVar.m3(new y.a() { // from class: c8.l5
                @Override // ua.y.a
                public final void a(String str, String str2) {
                    s6.a4(s6.this, C8, str, str2);
                }
            });
        }
    }

    public final void Ea(String str, int i10) {
        ja.c cVar;
        if (str != null) {
            String trim = str.trim();
            if (trim.isEmpty()) {
                return;
            }
            Iterator it = z8.v2.e(I()).iterator();
            while (true) {
                if (!it.hasNext()) {
                    cVar = null;
                    break;
                } else {
                    cVar = (ja.c) it.next();
                    if (cVar.d() == i10) {
                        break;
                    }
                }
            }
            if (cVar == null) {
                Da(trim);
                return;
            }
            z9.h c10 = z8.v2.c(cVar.d(), cVar.a());
            String h10 = i6.g0.f6993a.h(c10.getUrl(), trim);
            t8.f.a().h(c10.b());
            this.f2747m0.m0(trim);
            r4.a d10 = this.L0.d();
            if (d10 != null) {
                d10.v(h10);
                d10.o();
            } else {
                this.f2747m0.i1(h10, true);
            }
            R8();
        }
    }

    public final void Eb(int i10) {
        if (i10 == 0) {
            this.f2769x0.setBackgroundColor(0);
            return;
        }
        LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{new g6.g().h(this.f2749n0.d() ? 587202559 : 268435456).c(x8.h.e(I())).a()});
        int h10 = g6.y.h(I(), 4.0f);
        if (i10 == 3) {
            int i11 = h10 * 4;
            this.f2769x0.setPadding(i11, 0, i11, 0);
            layerDrawable.setLayerInset(0, i11, h10, i11, h10);
        } else {
            this.f2769x0.setPadding(0, 0, 0, 0);
            layerDrawable.setLayerInset(0, h10, h10, h10, h10);
        }
        g6.y.O(this.f2769x0, layerDrawable);
    }

    @Override // e8.n0.a
    public void F(String str) {
        int indexOf;
        String f10 = z8.w2.f(str);
        xb(f10);
        this.f2769x0.u(URLUtil.isHttpsUrl(f10), !this.f2747m0.W1(f10));
        int d12 = this.f2749n0.d1();
        if (this.f2736b1 && d12 == 0) {
            d12 = 2;
        }
        Cb(f10);
        com.tuyafeng.support.widget.z zVar = this.U1;
        if (zVar != null) {
            zVar.setTitle(i6.i0.f7006a.f(f10));
        }
        if (d12 == 0 || TextUtils.isEmpty(f10) || u9.d.m(I(), f10)) {
            return;
        }
        String E = z8.b0.E(f10);
        if (d12 == 2) {
            String f11 = i6.i0.f7006a.f(E);
            if (f11 != null && !f11.isEmpty()) {
                E = f11;
            }
        } else if (URLUtil.isNetworkUrl(E) && (indexOf = (E = E.substring(E.indexOf("://") + 3)).indexOf(47)) == E.length() - 1) {
            E = E.substring(0, indexOf);
        }
        this.f2769x0.setTitle(E);
    }

    public final String F8(String str) {
        return z8.b0.G(E8(), str);
    }

    public final void F9(f8.w wVar) {
        final WeakReference weakReference = new WeakReference(wVar);
        U7(new k8.o() { // from class: c8.q5
            @Override // k8.o
            public final void a(Object obj) {
                s6.i3(weakReference, (Integer) obj);
            }
        });
        wVar.i3(new h());
    }

    public final void Fa(String str, boolean z10) {
        Ga(str, z10, false);
    }

    public final void Fb() {
        String b10 = i6.i0.f7006a.b(G8());
        if (b10.isEmpty()) {
            v5.b.d().b("HISTORY_CACHE");
        } else {
            v5.b.a().e("HISTORY_CACHE").f(180).d("query", b10).a();
        }
        X9(false);
    }

    @Override // r4.f
    public void G(int i10, int i11, int i12) {
        mark.via.common.widget.t tVar = this.A0;
        if (tVar == null) {
            return;
        }
        tVar.v(i10, i11);
        this.A0.x(i12);
    }

    @Override // androidx.fragment.app.Fragment
    public void G1(boolean z10) {
        super.G1(z10);
        if (!z10) {
            ua();
            R1();
            return;
        }
        za();
        int a10 = x8.h.a(I());
        z8.l3.r(I(), a10);
        z8.l3.q(I(), a10);
        M1();
    }

    public final String G8() {
        r4.a d10 = this.L0.d();
        if (d10 == null) {
            return null;
        }
        return d10.getUrl();
    }

    public final void G9(f8.l0 l0Var) {
        o4.a aVar = this.L0;
        if (aVar == null) {
            return;
        }
        l0Var.q3(aVar.c(), this.L0.m());
        l0Var.p3(new l());
    }

    public final void Ga(String str, boolean z10, boolean z11) {
        String str2;
        if (str != null) {
            String trim = str.trim();
            if (trim.isEmpty()) {
                return;
            }
            String X0 = this.f2749n0.X0();
            i6.i0 i0Var = i6.i0.f7006a;
            if (!i0Var.t(trim) || (z10 && i0Var.p(trim))) {
                String h10 = i6.g0.f6993a.h(X0, trim);
                t8.f.a().h(this.f2749n0.I2());
                this.f2747m0.m0(trim);
                str2 = h10;
            } else {
                str2 = i0Var.v(trim, X0);
                if (u(str2)) {
                    return;
                }
            }
            r4.a d10 = this.L0.d();
            if (d10 == null || z11) {
                this.f2747m0.i1(str2, true);
            } else {
                d10.v(str2);
                d10.o();
            }
            R8();
        }
    }

    @Override // r4.f
    public void H(int i10) {
        r9();
        mark.via.common.widget.t tVar = this.A0;
        if (tVar == null) {
            return;
        }
        tVar.w(i10);
    }

    public final i6.e H8() {
        t4.b C8 = C8();
        if (C8 == null) {
            return null;
        }
        return new i6.e(C8);
    }

    public final void H9(tb.k0 k0Var) {
        this.f2751o0.setBlurEnabled(true);
        this.f2751o0.setDescendantFocusability(393216);
        this.f2751o0.clearFocus();
        k0Var.i0().a(new androidx.lifecycle.f() { // from class: c8.s4
            @Override // androidx.lifecycle.f
            public final void a(androidx.lifecycle.h hVar, Lifecycle.Event event) {
                s6.i6(s6.this, hVar, event);
            }
        });
        if (this.L0 == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (r4.a aVar : this.L0.c()) {
            n9.b bVar = new n9.b(aVar.getUrl(), aVar.getTitle());
            bVar.m(aVar.getId());
            arrayList.add(bVar);
        }
        k0Var.N3(arrayList);
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x002a A[Catch: Exception -> 0x001f, TryCatch #0 {Exception -> 0x001f, blocks: (B:15:0x0009, B:18:0x0010, B:8:0x0024, B:10:0x002a, B:12:0x0033), top: B:14:0x0009 }] */
    /* JADX WARN: Removed duplicated region for block: B:12:0x0033 A[Catch: Exception -> 0x001f, TRY_LEAVE, TryCatch #0 {Exception -> 0x001f, blocks: (B:15:0x0009, B:18:0x0010, B:8:0x0024, B:10:0x002a, B:12:0x0033), top: B:14:0x0009 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void Ha(PendingIntent pendingIntent) {
        Intent data;
        ActivityOptions makeBasic;
        if (pendingIntent == null) {
            return;
        }
        String G8 = G8();
        if (G8 != null) {
            try {
                if (!G8.isEmpty()) {
                    data = new Intent().setData(Uri.parse(G8));
                    Intent intent = data;
                    if (Build.VERSION.SDK_INT >= 34) {
                        pendingIntent.send(j0(), 0, intent);
                        return;
                    }
                    makeBasic = ActivityOptions.makeBasic();
                    z8.d.b(makeBasic);
                    pendingIntent.send(j0(), 0, intent, null, null, null, makeBasic.toBundle());
                    return;
                }
            } catch (Exception e10) {
                pc.a.i(e10);
                return;
            }
        }
        data = null;
        Intent intent2 = data;
        if (Build.VERSION.SDK_INT >= 34) {
        }
    }

    public final void I8() {
        r4.a d10 = this.L0.d();
        if (R8() || d10 == null) {
            return;
        }
        if (d10.j()) {
            if (d10.q()) {
                d10.s();
            }
            d10.g();
        } else {
            if (u9.d.o(I(), d10.getUrl())) {
                return;
            }
            this.f2747m0.B0();
        }
    }

    public void I9(boolean z10) {
        if (this.f2749n0.K1()) {
            Ma(true);
        }
    }

    public final void Ia() {
        String G8 = G8();
        String F8 = F8(G8);
        if (G8 == null || u9.d.m(I(), G8)) {
            G8 = "";
            F8 = "";
        }
        if (F8 == null || F8.isEmpty()) {
            F8 = X0(x7.u.f13089e1);
        }
        Ja(G8, F8);
    }

    public final void J7() {
        String G8 = G8();
        String F8 = F8(G8);
        if (F8 == null || F8.isEmpty()) {
            F8 = X0(x7.u.Qg);
        }
        k8(G8, F8);
    }

    public final void J8() {
        r4.a d10 = this.L0.d();
        if (R8() || d10 == null) {
            return;
        }
        if (!d10.n()) {
            this.f2747m0.U0();
            return;
        }
        if (d10.q()) {
            d10.s();
        }
        d10.l();
        this.f2747m0.s0();
    }

    public final boolean J9(final String str) {
        final Intent c10;
        String str2;
        String a10;
        if (str.startsWith("mailto:")) {
            MailTo parse = MailTo.parse(str);
            c10 = z8.f1.g(parse.getTo(), parse.getSubject(), parse.getBody(), parse.getCc());
        } else if (str.startsWith("tel:")) {
            c10 = new Intent("android.intent.action.VIEW", Uri.parse(str));
        } else if (str.startsWith("sms:")) {
            c10 = new Intent("android.intent.action.VIEW", Uri.parse(str));
        } else if (str.startsWith("magnet:") || str.startsWith("intent://")) {
            c10 = z8.f1.c(I(), str);
        } else if (str.startsWith("tg:")) {
            if (str.startsWith("tg://")) {
                str2 = str;
            } else {
                str2 = "tg://" + str.substring(str.indexOf("tg:") + 3);
            }
            c10 = z8.f1.c(I(), str2);
        } else if (str.contains("://")) {
            i6.i0 i0Var = i6.i0.f7006a;
            if (!i0Var.l(str) && !i0Var.s(str) && !z8.w2.z(str) && !z8.w2.t(str) && !z8.w2.s(str) && !str.startsWith("data:") && !str.startsWith("javascript:") && !str.startsWith("ftp://") && !str.startsWith("tg:") && !str.startsWith("view-source:")) {
                c10 = z8.f1.c(I(), str);
            }
            c10 = null;
        } else {
            if (str.indexOf(58) > 0 && !str.startsWith("data:") && !str.startsWith("javascript:") && !str.startsWith("about:")) {
                c10 = z8.f1.c(I(), str);
            }
            c10 = null;
        }
        if (c10 == null) {
            return false;
        }
        int P0 = this.f2747m0.P0(G8());
        if (P0 == 2 || !k9() || (a10 = z8.f1.a(I(), c10)) == null) {
            return true;
        }
        if (P0 != 1) {
            new h.b(j0()).h(a10.isEmpty() ? X0(x7.u.f13329v8) : Y0(x7.u.Y0, a10)).b(R.string.ok).e(new View.OnClickListener() { // from class: c8.i1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.M3(s6.this, c10, view);
                }
            }).f(new View.OnLongClickListener() { // from class: c8.j1
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return s6.b4(s6.this, str, c10, view);
                }
            }).a().s();
            return true;
        }
        try {
            N2(c10);
        } catch (Exception unused) {
            g6.n.q(I(), x7.u.qg);
        }
        return true;
    }

    public final void Ja(final String str, final String str2) {
        if (!p.z.e(I())) {
            g6.n.q(I(), x7.u.qg);
        } else if (Build.VERSION.SDK_INT >= 26) {
            a8.u1.v3(str, str2).f3(x0(), null);
        } else {
            ((autodispose2.n) x6.j.s(new Callable() { // from class: c8.s1
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    Integer valueOf;
                    valueOf = Integer.valueOf(w8.e.e(s6.this.I()));
                    return valueOf;
                }
            }).D(g7.a.c()).z(w6.b.b()).I(u8.b.a(b1()))).a(new a7.e() { // from class: c8.t1
                @Override // a7.e
                public final void accept(Object obj) {
                    s6.L4(s6.this, str, str2, (Integer) obj);
                }
            }, new x7.c0());
        }
    }

    @Override // e8.c0.a
    public void K(boolean z10, boolean z11, final Message message) {
        if (j9()) {
            message.sendToTarget();
            return;
        }
        String G8 = G8();
        String str = null;
        if (!this.f2747m0.V1(null, G8)) {
            if (this.f2749n0.g2().h() && !z11) {
                str = X0(x7.u.f13322v1);
            } else if (i6.i0.f7006a.s(G8) && !this.f2747m0.c1(G8)) {
                str = X0(x7.u.V0);
            }
        }
        if (str == null) {
            ea(message);
        } else {
            if (!o1()) {
                message.sendToTarget();
                return;
            }
            h.b e10 = new h.b(j0()).h(str).b(x7.u.X0).e(new View.OnClickListener() { // from class: c8.u5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.this.ea(message);
                }
            });
            Objects.requireNonNull(message);
            e10.g(new h.c() { // from class: c8.v5
                @Override // f6.h.c
                public final void onCancel() {
                    message.sendToTarget();
                }
            }).a().s();
        }
    }

    public final void K7() {
        String G8 = G8();
        if (u9.d.m(I(), G8)) {
            n8("https://", null);
        } else {
            n8(G8, E8());
        }
    }

    public final boolean K8(ClipData clipData) {
        Spanned fromHtml;
        int itemCount = clipData == null ? 0 : clipData.getItemCount();
        if (itemCount == 0) {
            return false;
        }
        CharSequence charSequence = null;
        for (int i10 = 0; i10 < itemCount; i10++) {
            ClipData.Item itemAt = clipData.getItemAt(i10);
            if (itemAt.getUri() != null) {
                charSequence = itemAt.getUri().toString();
            } else if (itemAt.getText() != null) {
                charSequence = itemAt.getText();
            } else {
                int i11 = Build.VERSION.SDK_INT;
                if (itemAt.getHtmlText() != null) {
                    if (i11 >= 24) {
                        fromHtml = Html.fromHtml(itemAt.getHtmlText(), 0);
                        charSequence = fromHtml.toString();
                    } else {
                        charSequence = Html.fromHtml(itemAt.getHtmlText()).toString();
                    }
                }
            }
            if (charSequence != null && charSequence.length() > 0) {
                break;
            }
        }
        if (charSequence != null && charSequence.length() != 0) {
            String charSequence2 = charSequence.toString();
            List e10 = i6.g0.f6993a.e(charSequence2);
            if (e10.size() == 1) {
                ca((String) e10.get(0));
            } else {
                ca(charSequence2);
            }
        }
        return true;
    }

    public final void K9() {
        l9();
        a8.k.m3().f3(x0(), a8.k.class.getSimpleName());
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0081  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0086  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00f9  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0124  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x014e  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0153  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0161  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x015a  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0150  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0128  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x00fb  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x00cc  */
    /* JADX WARN: Type inference failed for: r10v0, types: [androidx.fragment.app.Fragment, c8.s6] */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v12 */
    /* JADX WARN: Type inference failed for: r11v13 */
    /* JADX WARN: Type inference failed for: r11v3 */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v5 */
    /* JADX WARN: Type inference failed for: r11v6 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v8, types: [int] */
    /* JADX WARN: Type inference failed for: r11v9, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r6v23, types: [w9.l] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void Ka(int i10, boolean z10) {
        boolean z11;
        int d10;
        pc.a.a("try to set ui mode: %d, tab bar enabled: %s, orientation: %d", Integer.valueOf(i10), Boolean.valueOf(z10), Integer.valueOf(this.A1));
        int i11 = i10;
        if (i10 < 0 || i10 > 4) {
            i11 = -1;
        }
        ?? r11 = i11;
        if (this.f2750n1) {
            r11 = 4;
            z10 = false;
        }
        if (r11 == -1) {
            r11 = this.Z0;
            this.f2749n0.j(r11);
        }
        if (r11 == 0 || r11 == 3) {
            r11 = r11;
            if (this.A1 == 2) {
                r11 = r11 == 3 ? 2 : 1;
            }
            z10 = false;
        }
        if (this.W0 == r11 && z10 == this.f2736b1) {
            Db(r11);
            return;
        }
        R8();
        int i12 = this.W0;
        if (i12 != -1) {
            if ((i12 == 0) == (r11 == 0)) {
                if ((i12 == 3) == (r11 == 3)) {
                    z11 = false;
                    this.f2771y0.removeAllViews();
                    this.f2767w0.removeAllViews();
                    W7(z10);
                    if (z11) {
                        Db(r11);
                    }
                    if (r11 != 0) {
                        this.f2771y0.addView(this.f2769x0);
                        mark.via.common.widget.t tVar = this.A0;
                        if (tVar != null) {
                            this.f2771y0.addView(tVar);
                        }
                        this.f2767w0.addView(this.f2763u0);
                    } else if (r11 == 1 || r11 == 2) {
                        if (r11 == 1) {
                            this.f2771y0.addView(this.f2763u0);
                            mark.via.common.widget.t tVar2 = this.A0;
                            if (tVar2 != null) {
                                this.f2771y0.addView(tVar2);
                            }
                        } else {
                            mark.via.common.widget.t tVar3 = this.A0;
                            if (tVar3 != null) {
                                this.f2767w0.addView(tVar3);
                            }
                            this.f2767w0.addView(this.f2763u0);
                        }
                    } else if (r11 == 3) {
                        this.f2767w0.addView(this.f2769x0);
                        this.f2767w0.addView(this.f2763u0);
                    } else if (r11 == 4) {
                        this.f2771y0.addView(D8());
                    }
                    int d11 = g6.f.d(I(), x7.n.f12835w);
                    d10 = g6.f.d(I(), x7.n.F) + (!z10 ? d11 : 0);
                    int d12 = g6.f.d(I(), x7.n.f12814b);
                    ViewGroup.LayoutParams layoutParams = this.f2771y0.getLayoutParams();
                    layoutParams.height = (r11 != 2 || r11 == 3) ? 0 : d10;
                    this.f2771y0.setLayoutParams(layoutParams);
                    ViewGroup.LayoutParams layoutParams2 = this.f2767w0.getLayoutParams();
                    if (r11 != 3) {
                        layoutParams2.height = d12 + d10;
                    } else if (r11 == 1 || r11 == 4) {
                        layoutParams2.height = 0;
                    } else {
                        if (r11 == 0 || !z10) {
                            d11 = 0;
                        }
                        layoutParams2.height = d12 + d11;
                    }
                    this.f2767w0.setLayoutParams(layoutParams2);
                    RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) this.f2755q0.getLayoutParams();
                    boolean z12 = this.f2771y0.getChildCount() <= 0;
                    layoutParams3.addRule(3, !z12 ? this.f2771y0.getId() : 0);
                    layoutParams3.addRule(2, z12 ? 0 : this.f2767w0.getId());
                    this.f2755q0.setLayoutParams(layoutParams3);
                    Eb(r11);
                    if (this.f2756q1 && this.X0 == 1) {
                        this.f2753p0.setTranslationY((r11 != 2 || r11 == 3) ? 0.0f : d10);
                    }
                    this.W0 = r11;
                    this.f2736b1 = z10;
                    oa();
                }
            }
        }
        z11 = true;
        this.f2771y0.removeAllViews();
        this.f2767w0.removeAllViews();
        W7(z10);
        if (z11) {
        }
        if (r11 != 0) {
        }
        int d112 = g6.f.d(I(), x7.n.f12835w);
        d10 = g6.f.d(I(), x7.n.F) + (!z10 ? d112 : 0);
        int d122 = g6.f.d(I(), x7.n.f12814b);
        ViewGroup.LayoutParams layoutParams4 = this.f2771y0.getLayoutParams();
        layoutParams4.height = (r11 != 2 || r11 == 3) ? 0 : d10;
        this.f2771y0.setLayoutParams(layoutParams4);
        ViewGroup.LayoutParams layoutParams22 = this.f2767w0.getLayoutParams();
        if (r11 != 3) {
        }
        this.f2767w0.setLayoutParams(layoutParams22);
        RelativeLayout.LayoutParams layoutParams32 = (RelativeLayout.LayoutParams) this.f2755q0.getLayoutParams();
        if (this.f2771y0.getChildCount() <= 0) {
        }
        layoutParams32.addRule(3, !z12 ? this.f2771y0.getId() : 0);
        layoutParams32.addRule(2, z12 ? 0 : this.f2767w0.getId());
        this.f2755q0.setLayoutParams(layoutParams32);
        Eb(r11);
        if (this.f2756q1) {
            this.f2753p0.setTranslationY((r11 != 2 || r11 == 3) ? 0.0f : d10);
        }
        this.W0 = r11;
        this.f2736b1 = z10;
        oa();
    }

    @Override // e8.i0.a
    public void L(WebView webView) {
        String url;
        if (webView == null || !webView.getSettings().getJavaScriptEnabled() || (url = webView.getUrl()) == null || url.isEmpty() || i6.i0.f7006a.l(url)) {
            return;
        }
        i6.s.f7047a.a(new i6.e(webView), this.f2740f1, String.valueOf(webView.getId()));
    }

    public final void L7(final String str, final String str2, final String str3) {
        w5.k.l(j0()).e0(Y0(x7.u.f13306tb, i6.i0.f7006a.e(str))).v(true).B(g6.y.h(I(), 268.0f)).z(new String[]{X0(x7.u.f13293sb), X0(x7.u.f13381z8), X0(R.string.cancel)}, new AdapterView.OnItemClickListener() { // from class: c8.y2
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i10, long j10) {
                s6.W3(s6.this, str, str2, str3, adapterView, view, i10, j10);
            }
        }).f0();
    }

    public final void L8(final String str, final File file, int i10) {
        if (i10 == 0 || file == null) {
            return;
        }
        if ((i10 & 4) != 0) {
            this.R0.d(str, 4);
            ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.j6
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    x5.a f10;
                    f10 = x5.a.f(s6.this.ya(file, str));
                    return f10;
                }
            }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(b1()))).a(new a7.e() { // from class: c8.k6
                @Override // a7.e
                public final void accept(Object obj) {
                    s6.x3(s6.this, (x5.a) obj);
                }
            }, new x7.g0());
        }
        Uri fromFile = Uri.fromFile(file);
        if ((i10 & 1) != 0) {
            this.R0.d(str, 1);
            int lastIndexOf = file.getName().lastIndexOf(46);
            z8.f1.m(I(), fromFile, lastIndexOf > 0 ? l5.c.c(file.getName().substring(lastIndexOf + 1), "image/*") : "image/*");
        }
        if ((i10 & 2) != 0) {
            this.R0.d(str, 2);
            Aa(fromFile);
        }
    }

    public final void L9(final String str, final String str2) {
        ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.m1
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return s6.J3(str, str2);
            }
        }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(this))).a(new a7.e() { // from class: c8.n1
            @Override // a7.e
            public final void accept(Object obj) {
                s6.L3(s6.this, (x5.a) obj);
            }
        }, new x7.g0());
    }

    @Override // c8.wa
    public void M(String str) {
        g6.n.s(I(), str);
    }

    @Override // androidx.fragment.app.Fragment
    public void M1() {
        this.f2747m0.p1();
        if (this.B1) {
            z8.f.e(this.f2751o0);
        }
        com.tuyafeng.support.widget.v vVar = this.f2759s0;
        if (vVar == null || !vVar.z()) {
            this.L0.f();
        }
        this.P0.c(this.f2754p1);
        super.M1();
    }

    public final void M7() {
        i6.e H8 = H8();
        if (H8 == null) {
            return;
        }
        int min = Math.min(84, Math.max(8, this.f2749n0.V1()));
        int X1 = this.f2749n0.X1();
        if (X1 == 0) {
            X1 = -1;
        }
        i6.c0.f6985a.f(H8, X1, min, this.f2749n0.w0());
        d8.g.c().f(H8.getUrl(), X1);
        C8().setAccentColor(X1);
        yb(X1, true);
    }

    public final void M8() {
        mark.via.download.e eVar = this.N1;
        if (eVar == null) {
            return;
        }
        Xa(eVar);
        this.N1 = null;
    }

    public final void M9(String str) {
        l9();
        a8.k.n3(str).f3(x0(), a8.k.class.getSimpleName());
    }

    public final void Ma(boolean z10) {
        pc.a.a("set fullscreen: %s", Boolean.valueOf(z10));
        androidx.fragment.app.q j02 = j0();
        if (j02 instanceof Shell) {
            ((Shell) j02).k0(z10);
        } else if (j02 instanceof CustomTab) {
            ((CustomTab) j02).X(z10);
        }
        z8.l3.n(j0().getWindow(), z10);
        if (z10) {
            return;
        }
        this.f2773z0.setPadding(0, 0, 0, 0);
        this.f2771y0.setPadding(0, 0, 0, 0);
        this.f2767w0.setPadding(0, 0, 0, 0);
        this.f2763u0.setPadding(0, 0, 0, 0);
    }

    @Override // c8.wa
    public void N(Runnable runnable) {
        z8.h.d(this, runnable);
    }

    @Override // androidx.fragment.app.Fragment
    public void N1(boolean z10) {
        super.N1(z10);
        com.tuyafeng.support.widget.v vVar = this.f2759s0;
        if (vVar != null) {
            vVar.setInPipMode(z10);
        }
        if (z10) {
            this.f2771y0.setVisibility(8);
            this.f2767w0.setVisibility(8);
            return;
        }
        this.f2771y0.setVisibility(0);
        this.f2767w0.setVisibility(0);
        t4.b C8 = C8();
        if (C8 != null) {
            C8.onPause();
        }
    }

    public final void N7(String str, String str2) {
        if (str == null || str.isEmpty()) {
            return;
        }
        Intent h10 = z8.f1.h(str, str2);
        String u02 = this.f2749n0.u0();
        if (u02 == null || u02.isEmpty()) {
            z8.f1.j(I(), h10);
            return;
        }
        h10.setPackage(u02);
        if (z8.f1.j(I(), h10)) {
            return;
        }
        h10.setPackage(null);
        z8.f1.j(I(), h10);
    }

    public final void N8() {
        String str = this.O1;
        if (str == null || str.isEmpty()) {
            return;
        }
        String str2 = this.O1;
        this.O1 = null;
        sa(str2, 4);
    }

    public final void N9(final String str) {
        ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.v1
            @Override // java.util.concurrent.Callable
            public final Object call() {
                x5.a f10;
                f10 = x5.a.f(pa.r.d().j(str));
                return f10;
            }
        }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(this))).a(new a7.e() { // from class: c8.w1
            @Override // a7.e
            public final void accept(Object obj) {
                s6.o5(s6.this, (x5.a) obj);
            }
        }, new x7.g0());
    }

    public final void Na(boolean z10) {
        if (this.f2745k1 == z10) {
            return;
        }
        this.f2745k1 = z10;
        this.f2749n0.T(z10);
        Cb(G8());
        if (z10) {
            Ma(true);
            ub();
            U8();
        } else {
            fb();
            Ma(this.f2749n0.K1());
            this.f2753p0.postDelayed(new Runnable() { // from class: c8.e6
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.ub();
                }
            }, 200L);
        }
        g6.n.s(I(), z10 ? X0(x7.u.N5) : Y0(x7.u.f13039a7, X0(x7.u.L5)));
        wb();
    }

    @Override // e8.n0.a
    public void O(int i10) {
        int e10 = this.L0.e(i10);
        if (e10 < 0) {
            return;
        }
        f(this.L0.k(e10), e10);
    }

    public final boolean O7() {
        r4.a d10 = this.L0.d();
        if (d10 != null) {
            return d10.j() || !u9.d.o(I(), d10.getUrl());
        }
        return false;
    }

    public final boolean O8() {
        return x0().u0() > 0;
    }

    public final void O9(String str) {
        l9();
        if (str != null) {
            String trim = str.trim();
            if (!trim.isEmpty()) {
                cb.e0.R3(trim);
            }
        }
        g6.i.i(this, bb.i.class, bb.i.l3(true, 1), "RecordContainerFragment");
    }

    public final void Oa() {
        boolean s10 = this.f2749n0.g2().s();
        boolean z10 = s10 && (i() > 1 || O7() || P7());
        if (!s10) {
            q8();
        } else if (z10) {
            w5.k.l(I()).d0(x7.u.If).I(x7.u.O7).V(x7.u.f13185l, new k.m() { // from class: c8.t0
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.this.b8(false);
                }
            }).N(x7.u.J, new View.OnClickListener() { // from class: c8.u0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.this.b8(true);
                }
            }).f0();
        } else {
            b8(true);
        }
    }

    @Override // e8.i.a
    public o5.a P(WebView webView) {
        return new o5.a(webView, this.Q0, this.f2748m1);
    }

    public final boolean P7() {
        r4.a d10 = this.L0.d();
        return (d10 != null && d10.n()) || this.f2747m0.W0();
    }

    public final boolean P8() {
        return this.f2751o0.h();
    }

    public final void P9() {
        String n02;
        if (z8.c0.j() && ((n02 = this.f2749n0.n0()) == null || n02.isEmpty())) {
            g6.i.g(this, a9.o.class);
            return;
        }
        x0().y1("result", b1(), new androidx.fragment.app.i0() { // from class: c8.v3
            @Override // androidx.fragment.app.i0
            public final void a(String str, Bundle bundle) {
                s6.e5(s6.this, str, bundle);
            }
        });
        final int i10 = (this.W0 == 1 ? 48 : 80) | 8388613;
        t4.b C8 = C8();
        final String G8 = G8();
        final String z10 = pa.r.e().z(G8);
        if (C8 == null || !C8.getSettings().getJavaScriptEnabled() || !i6.i0.f7006a.s(G8)) {
            b9.g.q3(z10, i10).f3(x0(), null);
        } else {
            final String E8 = E8();
            i6.c0.f6985a.l(new i6.e(C8), new q7.l() { // from class: c8.w3
                @Override // q7.l
                public final Object invoke(Object obj) {
                    return s6.c3(s6.this, z10, G8, E8, i10, (String) obj);
                }
            });
        }
    }

    public final void Pa() {
        final boolean l10 = this.f2749n0.g2().l();
        final List e10 = z8.b4.e(I());
        if (l10) {
            for (int size = e10.size() - 1; size >= 0; size--) {
                int d10 = ((ja.c) e10.get(size)).d();
                if (d10 < 0 && d10 != -3 && d10 != -4 && d10 != -5) {
                    e10.remove(size);
                }
            }
        }
        w9.l lVar = this.f2749n0;
        final int U = l10 ? lVar.U() : lVar.l0();
        int size2 = e10.size();
        final String[] strArr = new String[size2];
        int i10 = 0;
        for (int i11 = 0; i11 < size2; i11++) {
            strArr[i11] = ((ja.c) e10.get(i11)).g();
            if (U == ((ja.c) e10.get(i11)).d()) {
                i10 = i11;
            }
        }
        w5.k.l(I()).d0(l10 ? x7.u.hh : x7.u.C0).b0(strArr, i10, new AdapterView.OnItemClickListener() { // from class: c8.f0
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i12, long j10) {
                s6.O3(s6.this, e10, U, l10, strArr, adapterView, view, i12, j10);
            }
        }).f0();
    }

    @Override // e8.i.a
    public boolean Q() {
        return this.f2746l1;
    }

    /* JADX WARN: Code restructure failed: missing block: B:18:0x0051, code lost:
    
        if (r6.d() != false) goto L27;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0064, code lost:
    
        r6 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:87:0x0062, code lost:
    
        if (g6.y.C(r3 ? r11.f2749n0.c0() : r12) != false) goto L27;
     */
    /* JADX WARN: Removed duplicated region for block: B:22:0x0070  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0085  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x009e  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00a5  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00ac  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x011c  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0127  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x012a  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0146  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0088  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x0073  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void Q7(int i10, boolean z10, boolean z11) {
        boolean z12;
        mark.via.common.widget.t tVar;
        mark.via.common.widget.m mVar;
        com.tuyafeng.support.widget.z zVar;
        boolean p10;
        boolean o10;
        int i11;
        int i12;
        Window window;
        int argb;
        pc.a.a("change color: %s, %s", Integer.toHexString(i10), String.valueOf(z10));
        WeakReference weakReference = this.f2739e1;
        if (weakReference != null) {
            Animator animator = (Animator) weakReference.get();
            if (animator != null && animator.isRunning()) {
                animator.cancel();
            }
            this.f2739e1 = null;
        }
        boolean P8 = P8();
        boolean z13 = i10 == 0;
        boolean d10 = this.f2749n0.d();
        i9.a E2 = this.f2749n0.E2();
        if (!d10) {
            if (!z13 || !E2.c()) {
            }
            Context I = I();
            int i13 = R.color.white;
            int b10 = g6.f.b(I, !d10 ? x7.m.f12809h : z12 ? x7.m.f12808g : R.color.white);
            Context I2 = I();
            if (!d10) {
                i13 = x7.m.f12806e;
            } else if (z12) {
                i13 = x7.m.f12805d;
            }
            int b11 = g6.f.b(I2, i13);
            this.f2765v0.setAccentColor(b11);
            this.f2769x0.r(b11, b10);
            tVar = this.A0;
            if (tVar != null) {
                tVar.y(b11, b10);
            }
            mVar = this.B0;
            if (mVar != null) {
                mVar.l(b11, b10);
            }
            zVar = this.U1;
            if (zVar != null) {
                zVar.setContentColor(b10);
            }
            this.f2737c1.setColor(Color.argb((d10 || z11) ? 0 : this.f2749n0.h2(), 0, 0, 0));
            p10 = z8.l3.p(j0(), z12);
            o10 = z8.l3.o(j0(), z12);
            i11 = Build.VERSION.SDK_INT;
            if (i11 >= 21 && (window = j0().getWindow()) != null) {
                window.setStatusBarColor((z12 || p10) ? 0 : Color.argb(51, 0, 0, 0));
                argb = (z12 || o10) ? 0 : Color.argb(51, 0, 0, 0);
                if (i11 < 29 && !z13) {
                    argb = (z12 || o10) ? i10 : g6.y.G(i10, -16777216, 0.2f);
                }
                window.setNavigationBarColor(argb);
                if (i11 >= 28) {
                    window.setNavigationBarDividerColor(argb);
                }
            }
            i12 = this.U0;
            this.U0 = i10;
            this.V0 = z11;
            if (i12 == i10) {
                z10 = false;
            }
            if (!z10) {
                ValueAnimator ofObject = ValueAnimator.ofObject(new ArgbEvaluator(), Integer.valueOf(i12), Integer.valueOf(i10));
                ofObject.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: c8.g4
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        s6.C5(s6.this, valueAnimator);
                    }
                });
                ofObject.setDuration(R0().getInteger(x7.q.f12995a));
                ofObject.start();
                this.f2739e1 = new WeakReference(ofObject);
                return;
            }
            if (z13 && P8) {
                this.f2767w0.setBackgroundColor(0);
                return;
            }
            this.f2751o0.k(i10, false);
            this.f2767w0.setBackgroundColor(i10);
            mark.via.common.widget.m mVar2 = this.B0;
            if (mVar2 != null) {
                mVar2.setBackgroundColor(i10);
                return;
            }
            return;
        }
        z12 = false;
        Context I3 = I();
        int i132 = R.color.white;
        int b102 = g6.f.b(I3, !d10 ? x7.m.f12809h : z12 ? x7.m.f12808g : R.color.white);
        Context I22 = I();
        if (!d10) {
        }
        int b112 = g6.f.b(I22, i132);
        this.f2765v0.setAccentColor(b112);
        this.f2769x0.r(b112, b102);
        tVar = this.A0;
        if (tVar != null) {
        }
        mVar = this.B0;
        if (mVar != null) {
        }
        zVar = this.U1;
        if (zVar != null) {
        }
        this.f2737c1.setColor(Color.argb((d10 || z11) ? 0 : this.f2749n0.h2(), 0, 0, 0));
        p10 = z8.l3.p(j0(), z12);
        o10 = z8.l3.o(j0(), z12);
        i11 = Build.VERSION.SDK_INT;
        if (i11 >= 21) {
            window.setStatusBarColor((z12 || p10) ? 0 : Color.argb(51, 0, 0, 0));
            if (z12) {
            }
            if (i11 < 29) {
                if (z12) {
                }
            }
            window.setNavigationBarColor(argb);
            if (i11 >= 28) {
            }
        }
        i12 = this.U0;
        this.U0 = i10;
        this.V0 = z11;
        if (i12 == i10) {
        }
        if (!z10) {
        }
    }

    public final boolean Q8() {
        r4.a d10 = d();
        return d10 != null && d8.d.c().g(d10.getId());
    }

    public final void Q9() {
        l9();
        if (this.Z0) {
            Wa();
        } else {
            g6.i.g(this, mark.via.download.b1.class);
        }
    }

    public final void Qa(boolean z10) {
        if (a1() == null) {
            return;
        }
        if (!z10) {
            mark.via.common.widget.f fVar = this.C0;
            if (fVar != null) {
                ViewParent parent = fVar.getParent();
                if (parent instanceof ViewGroup) {
                    ((ViewGroup) parent).removeView(this.C0);
                }
                this.C0 = null;
                return;
            }
            return;
        }
        if (this.C0 == null) {
            mark.via.common.widget.f fVar2 = (mark.via.common.widget.f) new h6.a(new mark.via.common.widget.f(I()), new RelativeLayout.LayoutParams(-1, g6.y.h(I(), 40.0f))).g(64, x7.p.U0).f(g6.e.a(I(), x7.k.f12788c)).c(true).l();
            this.C0 = fVar2;
            fVar2.setVisibility(8);
            this.C0.setCallback(new b());
            mark.via.common.widget.m mVar = this.B0;
            this.f2773z0.addView(this.C0, (mVar != null ? Math.max(this.f2773z0.indexOfChild(mVar), 0) : Math.max(this.f2773z0.indexOfChild(this.f2751o0), 0)) + 1);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void R1() {
        String str;
        com.tuyafeng.support.widget.v vVar;
        super.R1();
        wb();
        boolean z10 = k9() || !i1();
        if (z10 && ((vVar = this.f2759s0) == null || !vVar.z())) {
            this.L0.a();
        }
        if (z10 && this.f2757r0 == null) {
            a9();
            if (w9.n.e().n()) {
                this.f2747m0.m1(true);
            }
            this.f2747m0.w1();
            this.P0.e(this.f2754p1);
            this.f2747m0.Y1();
            j8.q qVar = this.G1;
            if (qVar != null && (str = this.f2743i1) != null) {
                ib(qVar.f(str), false);
            }
            R7();
        }
    }

    public final void R7() {
        if (w9.n.e().m()) {
            w9.n.e().x(false);
            t4.b C8 = C8();
            if (C8 == null) {
                return;
            }
            final WeakReference weakReference = new WeakReference(C8);
            C8.post(new Runnable() { // from class: c8.r4
                @Override // java.lang.Runnable
                public final void run() {
                    s6.l3(s6.this, weakReference);
                }
            });
        }
    }

    public final boolean R8() {
        if (x0().u0() <= 0) {
            return false;
        }
        ab();
        V8();
        x0().e1();
        return true;
    }

    public void R9(final String str) {
        t4.b C8 = C8();
        if (C8 != null) {
            C8.evaluateJavascript("javascript:(function(){var a=document.getElementsByClassName(\"box\"),b=0,c=a.length;if(0<c){var d=a[0].getBoundingClientRect().top;for(i=0;i<c;i++)if(a[i].getBoundingClientRect().top==d)b++;else break;return (d>0?d<<6:0)|b}return b})();", new ValueCallback() { // from class: c8.a3
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    s6.X2(s6.this, str, (String) obj);
                }
            });
        } else {
            S9(0, 0, str);
        }
    }

    public final void Ra(boolean z10) {
        if (a1() == null) {
            return;
        }
        if (!this.f2745k1 && z10) {
            ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.y3
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return s6.i5(s6.this);
                }
            }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(b1()))).a(new a7.e() { // from class: c8.z3
                @Override // a7.e
                public final void accept(Object obj) {
                    s6.y5(s6.this, (List) obj);
                }
            }, new x7.g0());
        } else if (this.B0 != null) {
            Cb(null);
            this.B0 = null;
        }
    }

    @Override // c8.wa
    public void S(int i10, int i11, View.OnClickListener onClickListener) {
        g6.n.r(I(), i10, i11, onClickListener);
    }

    @Override // androidx.fragment.app.Fragment
    public void S1(Bundle bundle) {
        super.S1(bundle);
        if (this.f2750n1) {
            return;
        }
        this.f2747m0.N1();
    }

    public final void S7() {
        U7(new k8.o() { // from class: c8.o0
            @Override // k8.o
            public final void a(Object obj) {
                s6.c4(s6.this, (Integer) obj);
            }
        });
    }

    public final void S8() {
        T8(true);
    }

    public final void S9(int i10, int i11, String str) {
        L0().y1("favoriteChanged", this, new androidx.fragment.app.i0() { // from class: c8.g3
            @Override // androidx.fragment.app.i0
            public final void a(String str2, Bundle bundle) {
                s6.K5(s6.this, str2, bundle);
            }
        });
        androidx.fragment.app.l0 x10 = L0().q().x(true);
        int i12 = x7.i.f12767a;
        int i13 = x7.i.f12773g;
        x10.v(i12, i13, i13, x7.i.f12768b).c(g6.i.f6228a, qa.e1.class, qa.e1.a3(i10, i11), null).g(null).i();
    }

    public final void Sa(String str) {
        sa(str, 1);
    }

    @Override // e8.l.a
    public void T() {
        pc.a.a("on hide custom view", new Object[0]);
        if (this.f2757r0 == null || this.G0 == null || this.L0.d() == null) {
            WebChromeClient.CustomViewCallback customViewCallback = this.G0;
            if (customViewCallback != null) {
                try {
                    customViewCallback.onCustomViewHidden();
                } catch (Exception unused) {
                }
                this.G0 = null;
                return;
            }
            return;
        }
        if (SystemClock.elapsedRealtime() - this.H0 < 800) {
            this.I0++;
        } else {
            this.I0 = 0;
        }
        z8.n3.i(I(), this.J1);
        this.f2753p0.setVisibility(0);
        this.f2757r0.setKeepScreenOn(false);
        com.tuyafeng.support.widget.v vVar = this.f2759s0;
        if (vVar != null) {
            ViewGroup viewGroup = (ViewGroup) vVar.getParent();
            if (viewGroup != null) {
                viewGroup.removeView(this.f2759s0);
            }
            this.f2759s0.removeAllViews();
        }
        Ma(this.f2745k1 || this.f2749n0.K1());
        this.f2759s0 = null;
        this.f2757r0 = null;
        try {
            this.G0.onCustomViewHidden();
        } catch (Exception unused2) {
        }
        this.G0 = null;
        if (!this.f2745k1 && !z8.g2.d(y0())) {
            fb();
        }
        wb();
    }

    public final void T7(final String str, final String str2, final String str3) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3) || !pa.r.i().o(str)) {
            return;
        }
        ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.y1
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return s6.R4(str, str2);
            }
        }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(b1()))).a(new a7.e() { // from class: c8.z1
            @Override // a7.e
            public final void accept(Object obj) {
                s6.b5(s6.this, str, str2, str3, (x5.a) obj);
            }
        }, new x7.g0());
    }

    public final void T8(boolean z10) {
        ImageView imageView;
        if (!this.f2758r1 || (imageView = this.f2761t0) == null) {
            return;
        }
        if (z10) {
            x.r.c(imageView).i(new Runnable() { // from class: c8.p3
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.f2761t0.setVisibility(8);
                }
            }).h(g6.y.h(I(), 32.0f)).a(0.0f).d(160L).f();
        } else {
            imageView.setVisibility(8);
        }
        this.f2758r1 = false;
    }

    public final void T9() {
        l9();
        g6.i.i(this, bb.i.class, bb.i.l3(true, 2), "RecordContainerFragment");
    }

    public final boolean Ta(String str) {
        return g1() && k9() && !O8() && this.f2759s0 == null && this.f2757r0 == null && !this.f2745k1 && !this.f2750n1 && i() <= 1 && u9.d.o(I(), str);
    }

    public final void U7(final k8.o oVar) {
        t4.b C8 = this.L0 == null ? null : C8();
        if (oVar == null || C8 == null || !C8.isShown()) {
            return;
        }
        i6.c0.f6985a.g(new i6.e(C8), new q7.l() { // from class: c8.w5
            @Override // q7.l
            public final Object invoke(Object obj) {
                return s6.V2(k8.o.this, (Integer) obj);
            }
        });
    }

    public final void U8() {
        if (!this.f2756q1 || this.X0 == 0 || this.B1) {
            return;
        }
        this.f2756q1 = false;
        int height = this.f2771y0.getHeight();
        int height2 = this.f2767w0.getHeight();
        boolean z10 = this.f2771y0.getChildCount() > 0;
        if (height > 0) {
            x.r.c(this.f2753p0).h(0.0f).d(180L).e(x8.h.b()).f();
            float f10 = -height;
            x.r.c(this.f2771y0).h(f10).d(180L).e(x8.h.b()).i(new Runnable() { // from class: c8.i0
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.f2771y0.setVisibility(8);
                }
            }).f();
            if (z10) {
                x.r.c(this.f2755q0).h(f10).d(180L).e(x8.h.b()).i(new Runnable() { // from class: c8.j0
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.f2755q0.setTranslationY(0.0f);
                    }
                }).f();
            }
        }
        if (height2 > 0) {
            float f11 = height2;
            x.r.c(this.f2767w0).h(f11).i(new Runnable() { // from class: c8.k0
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.f2767w0.setVisibility(8);
                }
            }).d(180L).e(x8.h.b()).f();
            mark.via.common.widget.m mVar = this.B0;
            if (mVar != null) {
                x.r.c(mVar).h(f11).d(180L).i(new Runnable() { // from class: c8.l0
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.B0.setTranslationY(0.0f);
                    }
                }).e(x8.h.b()).f();
            }
            mark.via.common.widget.f fVar = this.C0;
            if (fVar != null && fVar.getVisibility() == 0) {
                x.r.c(this.C0).h(f11).d(180L).i(new Runnable() { // from class: c8.m0
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.C0.setTranslationY(0.0f);
                    }
                }).e(x8.h.b()).f();
            }
            if (!z10) {
                x.r.c(this.f2755q0).h(f11).d(180L).e(x8.h.b()).i(new Runnable() { // from class: c8.n0
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.f2755q0.setTranslationY(0.0f);
                    }
                }).f();
            }
        }
        ha(false);
        ab();
    }

    public final void U9() {
        L0().y1("qrcode", this, new androidx.fragment.app.i0() { // from class: c8.z4
            @Override // androidx.fragment.app.i0
            public final void a(String str, Bundle bundle) {
                s6.j3(s6.this, str, bundle);
            }
        });
        g6.i.g(this, fb.q.class);
    }

    public final void Ua(final String str) {
        final String f10 = i6.i0.f7006a.f(str);
        if (f10 == null || f10.isEmpty()) {
            return;
        }
        final String v10 = z8.b0.v(str);
        if (v10 == null || v10.isEmpty()) {
            w5.k.l(I()).e0(Y0(x7.u.Jf, f10)).I(x7.u.X7).V(R.string.ok, null).f0();
        } else {
            w5.k.l(I()).e0(Y0(x7.u.Jf, f10)).J(v10).V(R.string.copy, new k.m() { // from class: c8.k1
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    g6.n.a(s6.this.I(), v10, x7.u.hg);
                }
            }).N(R.string.cancel, null).R(x7.u.f13346x, new View.OnClickListener() { // from class: c8.l1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    s6.B5(s6.this, str, f10, view);
                }
            }).f0();
        }
    }

    @Override // e8.j.a
    public WebResourceResponse V(WebResourceRequest webResourceRequest, String str, String str2) {
        return this.f2747m0.E0(webResourceRequest, str, str2);
    }

    @Override // androidx.fragment.app.Fragment
    public void V1(View view, Bundle bundle) {
        super.V1(view, bundle);
        pc.a.a("BrowserFragment::onViewCreated", new Object[0]);
        long elapsedRealtime = SystemClock.elapsedRealtime();
        this.f2749n0.Z0();
        String P1 = this.f2749n0.P1();
        if (P1 != null && !P1.isEmpty()) {
            lb.b.c(z8.c1.G(I(), P1));
        }
        X8();
        Z8();
        g9();
        f9();
        W8();
        final boolean z10 = bundle != null;
        this.f2751o0.post(new Runnable() { // from class: c8.o3
            @Override // java.lang.Runnable
            public final void run() {
                s6.K3(s6.this, z10);
            }
        });
        w8();
        pc.a.a("BrowserFragment::onViewCreated, cost time: %d", Long.valueOf(SystemClock.elapsedRealtime() - elapsedRealtime));
    }

    public final void V7(String str, String str2) {
        L0().y1("bookmarkDialogResult2", this, new androidx.fragment.app.i0() { // from class: c8.x5
            @Override // androidx.fragment.app.i0
            public final void a(String str3, Bundle bundle) {
                s6.A4(s6.this, str3, bundle);
            }
        });
        b8.n.o3(str, str2).f3(x0(), b8.n.class.getSimpleName());
    }

    public final void V8() {
        if (this.f2751o0.i()) {
            this.f2753p0.setImportantForAccessibility(0);
            z8.l.b(this.B0);
        }
    }

    public final void V9() {
        if (g6.i.d(this)) {
            return;
        }
        j8.p.C3().f3(x0(), null);
    }

    public final void Va(View view) {
        ArrayList arrayList = new ArrayList();
        final HashMap hashMap = new HashMap();
        Bundle w02 = w0();
        ArrayList<Bundle> b10 = w02 == null ? null : g6.d.b(w02, "android.support.customtabs.extra.MENU_ITEMS", Bundle.class);
        if (b10 != null) {
            int i10 = 0;
            for (Bundle bundle : b10) {
                String string = bundle.getString("android.support.customtabs.customaction.MENU_ITEM_TITLE");
                PendingIntent pendingIntent = (PendingIntent) g6.d.a(bundle, "android.support.customtabs.customaction.PENDING_INTENT", PendingIntent.class);
                if (string != null && pendingIntent != null) {
                    i10++;
                    hashMap.put(Integer.valueOf(i10), pendingIntent);
                    arrayList.add(new k.l(i10, string));
                }
            }
        }
        com.tuyafeng.support.widget.z zVar = this.U1;
        if (zVar != null && zVar.findViewById(990) == null) {
            arrayList.add(new k.l(990, X0(x7.u.f13074d0)));
        }
        arrayList.add(new k.l(994, X0(x7.u.f13059c)));
        arrayList.add(new k.l(993, X0(x7.u.F)));
        arrayList.add(new k.l(996, X0(x7.u.f13116g0)));
        boolean D = this.f2749n0.g2().D();
        String G8 = G8();
        if (D && i6.i0.f7006a.s(G8) && !r9.g.a().e(G8) && sc.c().d().C(G8)) {
            arrayList.add(new k.l(997, X0(x7.u.Ah)));
        }
        arrayList.add(new k.l(992, X0(x7.u.f13281s)));
        arrayList.add(new k.l(995, X0(x7.u.f13195l9)));
        w5.k.l(I()).C(arrayList, new AdapterView.OnItemClickListener() { // from class: c8.v
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view2, int i11, long j10) {
                s6.l5(s6.this, hashMap, adapterView, view2, i11, j10);
            }
        }).i0(view, view.getWidth(), g6.y.h(I(), 4.0f));
    }

    @Override // c8.wa
    public void W(String str, int i10, View.OnClickListener onClickListener) {
        new h.b(j0()).h(str).j(true).c(i10, onClickListener).a().s();
    }

    public final void W7(boolean z10) {
        mark.via.common.widget.t tVar = this.A0;
        if (z10 == (tVar != null)) {
            return;
        }
        if (z10) {
            this.A0 = (mark.via.common.widget.t) new h6.a(new mark.via.common.widget.t(I()), new FrameLayout.LayoutParams(-1, g6.f.d(I(), x7.n.f12835w))).V(new a.InterfaceC0077a() { // from class: c8.h3
                @Override // h6.a.InterfaceC0077a
                public final void a(Object obj) {
                    s6.Q3(s6.this, (mark.via.common.widget.t) obj);
                }
            }).l();
            return;
        }
        tVar.setOnTabItemClickListener(null);
        this.A0.setOnNewTabButtonClickListener(null);
        this.A0.setOnDeleteItemClickListener(null);
        this.A0.setOnMoveTabListener(null);
        this.A0.setOnDeleteTabsListener(null);
        this.A0.setOnDuplicateTabListener(null);
        this.A0 = null;
    }

    public final void W8() {
        yb(0, false);
        this.f2753p0.setBackgroundColor(0);
        this.f2753p0.setForeground(this.f2737c1);
        this.f2747m0.r0();
        this.f2747m0.q0();
        this.f2747m0.p0();
        if (this.f2749n0.v().l()) {
            return;
        }
        z8.l3.n(z8.l3.e(y0()), false);
    }

    public final void W9() {
        L0().y1("restore_tabs", this, new androidx.fragment.app.i0() { // from class: c8.s2
            @Override // androidx.fragment.app.i0
            public final void a(String str, Bundle bundle) {
                s6.E5(s6.this, str, bundle);
            }
        });
        g6.i.g(this, pc.class);
    }

    public final void Wa() {
        x0().q().c(x7.p.C, f8.z.class, f8.d.f().g((this.W0 == 1 ? 48 : 80) | 8388613).j(B8()).h(-1).a(), null).g(null).i();
        kb();
        S8();
    }

    @Override // e8.k.a
    public boolean X(ValueCallback valueCallback, WebChromeClient.FileChooserParams fileChooserParams) {
        Intent createIntent;
        String[] acceptTypes;
        CharSequence title;
        this.F0 = valueCallback;
        try {
            createIntent = fileChooserParams.createIntent();
            acceptTypes = fileChooserParams.getAcceptTypes();
            ArrayList arrayList = new ArrayList();
            if (acceptTypes != null && acceptTypes.length > 0) {
                for (String str : acceptTypes) {
                    if (str != null) {
                        String trim = str.trim();
                        if (!trim.isEmpty()) {
                            if (trim.charAt(0) == '.') {
                                trim = l5.c.c(trim.substring(1), null);
                            }
                            if (trim != null && !arrayList.contains(trim)) {
                                arrayList.add(trim);
                            }
                        }
                    }
                }
            }
            pc.a.a("upload file, mime types: %s", arrayList);
            if (arrayList.isEmpty()) {
                createIntent.setType("*/*");
            } else if (arrayList.size() == 1) {
                createIntent.setType((String) arrayList.get(0));
            } else {
                createIntent.setType("*/*");
                createIntent.putExtra("android.intent.extra.MIME_TYPES", (String[]) arrayList.toArray(new String[0]));
            }
            title = fileChooserParams.getTitle();
            String str2 = (String) title;
            if (TextUtils.isEmpty(str2)) {
                str2 = X0(x7.u.Pf);
            }
            P2(Intent.createChooser(createIntent, str2), 111);
        } catch (Exception unused) {
        }
        return true;
    }

    public final void X7(WebView webView) {
        PrintDocumentAdapter createPrintDocumentAdapter;
        if (webView == null || Build.VERSION.SDK_INT < 21) {
            return;
        }
        Context j02 = j0();
        if (j02 instanceof Shell) {
            j02 = ((Shell) j0()).f0();
        }
        PrintManager printManager = (PrintManager) g6.f.f(j02, PrintManager.class);
        if (printManager == null) {
            g6.n.q(I(), x7.u.qg);
            return;
        }
        String title = webView.getTitle();
        if (title == null || title.isEmpty()) {
            title = i6.i0.f7006a.f(webView.getUrl());
        }
        if (title == null || title.isEmpty()) {
            title = String.format(Locale.getDefault(), "%s - %s", X0(x7.u.Qg), z8.t1.d());
        }
        createPrintDocumentAdapter = webView.createPrintDocumentAdapter(title);
        try {
            printManager.print(title, createPrintDocumentAdapter, new PrintAttributes.Builder().build());
        } catch (Exception unused) {
            g6.n.q(I(), x7.u.qg);
        }
    }

    public final void X8() {
        ab.a a10 = ab.b.a();
        this.M0 = a10;
        a10.c(new a.InterfaceC0005a() { // from class: c8.i6
            @Override // ab.a.InterfaceC0005a
            public final void a() {
                s6.D3(s6.this);
            }
        });
        this.M0.a(I());
    }

    public final void X9(boolean z10) {
        if (z10) {
            O9(null);
        } else {
            T9();
        }
    }

    public final void Xa(mark.via.download.e eVar) {
        boolean z10;
        if (g6.i.d(this) || eVar == null || eVar.h() == null) {
            return;
        }
        if (this.O0.f() && this.O0.a(j0(), eVar.h())) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 33 && !g6.f.g(I(), "android.permission.POST_NOTIFICATIONS")) {
            try {
                this.S1.a("android.permission.POST_NOTIFICATIONS");
            } catch (Exception e10) {
                pc.a.i(e10);
            }
        }
        if (!this.O0.h() && eVar.h().startsWith("blob:")) {
            t4.b C8 = C8();
            if (C8 == null) {
                g6.n.q(I(), x7.u.K1);
                return;
            } else {
                g6.n.q(I(), x7.u.f13318ua);
                s4.b.g(C8, c8.a.a(y0(), this.f2740f1, eVar.h()));
                return;
            }
        }
        if (eVar.h().startsWith("https://wormhole.app/download-stream/")) {
            t4.b C82 = C8();
            if (C82 == null) {
                g6.n.q(I(), x7.u.K1);
                return;
            }
            g6.n.q(I(), x7.u.f13318ua);
            String b10 = l5.b.b(eVar.h(), eVar.b(), eVar.e());
            if (!g6.p.f(b10)) {
                v5.b.a().e("dl").f(60).d(eVar.h(), b10).a();
            }
            s4.b.g(C82, "javascript:(function(){(function(a){return fetch(a).then(function(c){return c.blob()}).then(function(c){return new Promise(function(d,e){var b=new FileReader;b.onloadend=function(){return d(b.result)};b.onerror=e;b.readAsDataURL(c)})})})(\"__URL__\").then(function(a){window.via.download(\"__SECRET__\",\"__URL__\",a)}).catch(function(a){})})();".replace("__URL__", eVar.h()).replace("__SECRET__", this.f2740f1));
            return;
        }
        String x10 = this.f2749n0.x();
        if (z8.b1.o(x10)) {
            z10 = z8.b1.a(I(), Uri.parse(x10));
        } else {
            int i10 = Build.VERSION.SDK_INT;
            z10 = i10 >= 29 || i10 < 23 || g6.f.g(I(), "android.permission.WRITE_EXTERNAL_STORAGE");
        }
        if (z10) {
            mark.via.download.m.n3(eVar).f3(x0(), null);
        } else {
            na(eVar);
        }
    }

    @Override // r4.f
    public void Y(int i10, int i11) {
        if (j9()) {
            R8();
        }
        Bb(false);
        mark.via.common.widget.t tVar = this.A0;
        if (tVar == null) {
            return;
        }
        tVar.x(i11);
    }

    public final void Y7(int[] iArr) {
        if (iArr == null || iArr.length == 0) {
            return;
        }
        if (iArr.length == 1) {
            this.f2747m0.C0(iArr[0]);
            return;
        }
        pc.a.a("delete tabs: %s", Arrays.toString(iArr));
        ArrayList arrayList = new ArrayList();
        int k10 = k();
        boolean z10 = false;
        for (int i10 : iArr) {
            if (i10 == k10) {
                z10 = true;
            }
            r4.a k11 = this.L0.k(i10);
            if (k11 != null) {
                arrayList.add(k11);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        this.f2747m0.L1(arrayList);
        if (z10) {
            int i11 = iArr[iArr.length - 1] - 1;
            int i12 = i();
            if (i11 < 0) {
                i11 = iArr[0];
                int i13 = i11 + 1;
                if (i13 >= i12) {
                    int length = iArr.length;
                    int i14 = 0;
                    while (true) {
                        if (i14 >= length) {
                            i11 = -1;
                            break;
                        } else {
                            if (i11 != iArr[i14]) {
                                break;
                            }
                            i11--;
                            i14++;
                        }
                    }
                } else {
                    i11 = i13;
                }
            }
            if (i11 >= 0) {
                this.L0.j(i11);
            } else {
                this.f2747m0.g1("", false, i12);
                if (this.L0.j(i12)) {
                    this.f2747m0.V0();
                }
            }
        }
        for (int i15 : iArr) {
            this.L0.b(i15);
        }
    }

    public final void Y8() {
        if (this.f2761t0 != null) {
            return;
        }
        this.f2761t0 = (ImageView) new h6.a(new ImageView(I()), new FrameLayout.LayoutParams(-2, -2)).E(g6.y.h(I(), 10.0f)).V(new a.InterfaceC0077a() { // from class: c8.y4
            @Override // h6.a.InterfaceC0077a
            public final void a(Object obj) {
                s6.E4(s6.this, (ImageView) obj);
            }
        }).l();
        ta();
        new mark.via.common.widget.t0(this.f2761t0).k(new d());
    }

    public final void Y9() {
        l9();
        g6.i.i(this, bb.i.class, bb.i.l3(true, 3), "RecordContainerFragment");
    }

    public final void Ya() {
        Za(null);
    }

    @Override // r4.f
    public void Z(r4.a aVar, int i10) {
        R8();
        if (this.L0.i() > 1) {
            this.f2765v0.j();
        }
        r9();
        mark.via.common.widget.t tVar = this.A0;
        if (tVar == null) {
            return;
        }
        tVar.u(i10);
    }

    public final void Z7(int i10, int i11) {
        ArrayList arrayList = new ArrayList();
        if (i11 == 4 || i11 == 2 || i11 == 1) {
            int i12 = i11 == 4 ? 0 : i10 + 1;
            for (int i13 = i() - 1; i13 >= i12; i13--) {
                arrayList.add(Integer.valueOf(i13));
            }
        }
        if (i11 == 3 || i11 == 1) {
            for (int i14 = i10 - 1; i14 >= 0; i14--) {
                arrayList.add(Integer.valueOf(i14));
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        Y7(g6.a.d(arrayList));
    }

    public final void Z8() {
        this.D0 = new n();
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("com.noobjsk.browse.MEDIA_PLAY");
        intentFilter.addAction("com.noobjsk.browse.MEDIA_FASTFORWARD");
        intentFilter.addAction("com.noobjsk.browse.MEDIA_REWIND");
        if (Build.VERSION.SDK_INT >= 33) {
            I().registerReceiver(this.D0, intentFilter, 4);
        } else {
            I().registerReceiver(this.D0, intentFilter);
        }
    }

    public final void Z9() {
        aa(2);
    }

    public final void Za(String str) {
        EditText editText = (EditText) this.f2751o0.f2444m.findViewById(f8.o.f6012e);
        if (editText != null) {
            editText.setText(str);
            return;
        }
        int i10 = this.W0;
        x0().q().c(x7.p.C, f8.h.class, f8.d.f().g(((i10 == 1 || i10 == 4) ? 48 : 80) | 8388613).j(B8()).i(this.V0 && P8()).e("TEXT", str).a(), f8.h.f5984v0).g(null).i();
        S8();
    }

    @Override // o8.d
    public void a(boolean z10) {
        if (this.B1 != z10 || this.E1) {
            return;
        }
        if (z10) {
            this.E1 = true;
            this.f2751o0.post(new Runnable() { // from class: c8.q0
                @Override // java.lang.Runnable
                public final void run() {
                    s6.P5(s6.this);
                }
            });
            this.B1 = false;
            return;
        }
        this.E1 = true;
        boolean z11 = this.f2767w0.getVisibility() == 0;
        this.C1 = z11;
        this.D1 = this.f2758r1;
        if (z11) {
            this.f2767w0.setVisibility(8);
        }
        if (this.D1) {
            T8(false);
        }
        this.E1 = false;
        this.B1 = true;
    }

    @Override // o8.e
    public boolean a0(Intent intent) {
        if (intent == null) {
            return false;
        }
        boolean H = z8.b0.H(intent);
        if (H) {
            L0().g1(null, 1);
        }
        this.f2747m0.q1(intent);
        return H;
    }

    public final void a8() {
        mark.via.common.widget.v0 v0Var = this.f2764u1;
        if (v0Var != null) {
            v0Var.c();
        }
        this.f2738d1 = -1L;
        if (this.f2757r0 == null && g1() && !n1()) {
            Ka(this.f2749n0.v0(), this.f2749n0.v().t());
        }
    }

    public final void a9() {
        int i02 = this.f2749n0.i0();
        z8.n3.i(I(), i02 != 2 ? i02 != 3 ? i02 != 4 ? 2 : 0 : 1 : 10);
        this.O0.j(this.f2749n0.C2());
        boolean F = this.f2749n0.F();
        this.f2735a1 = F;
        this.f2769x0.t((F && Q8()) ? false : true, false);
        this.f2768w1 = this.f2749n0.p2();
        ub();
        Ka(this.f2749n0.v0(), this.f2749n0.v().t());
        this.Y0 = this.f2749n0.l2() == 2;
        boolean z10 = z8.l3.f13851a && !z8.l.d();
        this.f2751o0.n(z10);
        this.f2751o0.m(z10);
        Ab();
        this.f2737c1.setColor(Color.argb((!this.f2749n0.d() || this.V0) ? 0 : this.f2749n0.h2(), 0, 0, 0));
        int i10 = g6.y.C(this.f2749n0.c0()) ? 128 : 64;
        if (!this.f2749n0.d()) {
            i10 = 0;
        }
        this.f2751o0.setWindowFilterColor(Color.argb(Math.max(i10, (int) ((this.f2749n0.E2().b() / 100.0f) * 255.0f)), 0, 0, 0));
        this.f2747m0.Y0();
        Ra(this.f2749n0.v().r());
        x8.g.f(this.f2769x0);
        this.f2747m0.g2();
        Qa(true);
    }

    public final void aa(int i10) {
        String G8 = G8();
        if (G8 != null && !G8.isEmpty()) {
            i6.i0 i0Var = i6.i0.f7006a;
            if (!i0Var.l(G8)) {
                final String e10 = i0Var.e(G8);
                if (TextUtils.isEmpty(e10)) {
                    return;
                }
                L0().y1("result", this, new androidx.fragment.app.i0() { // from class: c8.d1
                    @Override // androidx.fragment.app.i0
                    public final void a(String str, Bundle bundle) {
                        s6.g6(s6.this, e10, str, bundle);
                    }
                });
                g6.i.h(this, jb.u4.class, jb.u4.U3(e10, i10));
                return;
            }
        }
        g6.i.g(this, jb.y4.class);
    }

    public final void ab() {
        if (this.f2745k1 || this.f2758r1 || !this.Y0 || this.f2756q1) {
            return;
        }
        if (this.f2761t0 == null) {
            Y8();
        }
        x.r.c(this.f2761t0).j(new Runnable() { // from class: c8.o4
            @Override // java.lang.Runnable
            public final void run() {
                s6.t4(s6.this);
            }
        }).h(0.0f).a(1.0f).d(160L).f();
        this.f2758r1 = true;
    }

    @Override // c8.wa
    public void b(int i10) {
        this.f2747m0.K1(this.L0.k(i10));
        this.L0.b(i10);
    }

    @Override // o8.b
    public void b0(boolean z10) {
        tb();
    }

    public final void b8(boolean z10) {
        if (!z10) {
            int i10 = i();
            this.f2747m0.g1(null, true, i10);
            for (int i11 = i10 - 1; i11 >= 0; i11--) {
                this.f2747m0.C0(i11);
            }
            z8.h.b(new Runnable() { // from class: c8.n2
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.f2747m0.h2();
                }
            });
        }
        w9.p g22 = this.f2749n0.g2();
        g22.V(false);
        this.f2749n0.g0(g22);
        w9.n.e().u(true);
        g6.n.q(I(), x7.u.K6);
        this.f2747m0.l1();
        this.f2769x0.setIncognitoModeEnabled(true ^ this.f2747m0.W1(G8()));
    }

    public final void b9() {
        if (this.B0 != null) {
            return;
        }
        mark.via.common.widget.m mVar = (mark.via.common.widget.m) new h6.a(new mark.via.common.widget.m(I()), new RelativeLayout.LayoutParams(-1, g6.y.h(I(), 40.0f))).g(64, x7.p.U0).c(true).V(new a.InterfaceC0077a() { // from class: c8.m6
            @Override // h6.a.InterfaceC0077a
            public final void a(Object obj) {
                s6.Y2(s6.this, (mark.via.common.widget.m) obj);
            }
        }).l();
        this.B0 = mVar;
        mVar.m(Collections.EMPTY_LIST, null);
        this.B0.setCallback(new a());
    }

    public final void ba() {
        ca("");
    }

    public final void bb(final boolean z10, final int i10) {
        final String G8 = G8();
        final int T0 = this.f2747m0.T0(G8);
        final int D0 = this.f2749n0.D0();
        final boolean z11 = T0 > 0 || z10;
        if (z11 && T0 == 0) {
            T0 = D0;
        }
        if (!z11) {
            T0 = D0;
        }
        LinearLayout linearLayout = (LinearLayout) new h6.a(new LinearLayout(I()), new FrameLayout.LayoutParams(-1, -2)).V(new a.InterfaceC0077a() { // from class: c8.y0
            @Override // h6.a.InterfaceC0077a
            public final void a(Object obj) {
                ((LinearLayout) obj).setOrientation(1);
            }
        }).l();
        final TextView textView = (TextView) new h6.a(new TextView(I()), new LinearLayout.LayoutParams(-1, -2)).r(1, 0, 16, 0, 16).V(new a.InterfaceC0077a() { // from class: c8.z0
            @Override // h6.a.InterfaceC0077a
            public final void a(Object obj) {
                s6.I3(s6.this, T0, (TextView) obj);
            }
        }).l();
        final int i11 = T0;
        mark.via.common.widget.w0 w0Var = (mark.via.common.widget.w0) new h6.a(new mark.via.common.widget.w0(new ContextThemeWrapper(j0(), x7.v.f13390f)), new LinearLayout.LayoutParams(-1, -2)).H(1, 16, 0, 16, 0).t(1, 16).V(new a.InterfaceC0077a() { // from class: c8.a1
            @Override // h6.a.InterfaceC0077a
            public final void a(Object obj) {
                s6.S4(s6.this, i11, z11, D0, textView, G8, (mark.via.common.widget.w0) obj);
            }
        }).l();
        linearLayout.addView(textView);
        linearLayout.addView(w0Var);
        if (z11) {
            linearLayout.addView((TextView) new h6.a(new TextView(I()), new LinearLayout.LayoutParams(-1, -2)).r(1, 0, 2, 0, 8).V(new a.InterfaceC0077a() { // from class: c8.b1
                @Override // h6.a.InterfaceC0077a
                public final void a(Object obj) {
                    s6.r5(s6.this, (TextView) obj);
                }
            }).l());
        }
        w5.k.l(I()).y(linearLayout).s(2).T(new DialogInterface.OnCancelListener() { // from class: c8.c1
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface dialogInterface) {
                s6.W2(s6.this, z10, i10, dialogInterface);
            }
        }).f0();
    }

    @Override // c8.wa
    public List c() {
        return this.L0.c();
    }

    @Override // c8.wa
    public String c0() {
        return this.f2740f1;
    }

    public final void c8() {
        i6.e H8 = H8();
        if (H8 == null) {
            return;
        }
        i6.c0.f6985a.i(H8, new q7.l() { // from class: c8.e1
            @Override // q7.l
            public final Object invoke(Object obj) {
                return s6.T2(s6.this, (Integer) obj);
            }
        });
    }

    public final void c9() {
        this.f2740f1 = UUID.randomUUID().toString();
        this.Q0 = sc.c();
        z8.h.b(new Runnable() { // from class: c8.r5
            @Override // java.lang.Runnable
            public final void run() {
                s6.G3(s6.this);
            }
        });
    }

    public final void ca(String str) {
        if (k9()) {
            L0().y1("input", this, new androidx.fragment.app.i0() { // from class: c8.q4
                @Override // androidx.fragment.app.i0
                public final void a(String str2, Bundle bundle) {
                    s6.s3(s6.this, str2, bundle);
                }
            });
            int i10 = this.W0;
            boolean z10 = (i10 == 2 || i10 == 3) ? false : true;
            boolean z11 = (this.U0 == 0 || this.f2749n0.d()) ? false : true;
            boolean z12 = z10 && !z11 && P8();
            String G8 = G8();
            mark.via.common.widget.m mVar = this.B0;
            w.d i11 = mVar == null ? null : mVar.i(G8);
            String str2 = i11 == null ? null : (String) i11.f12339b;
            ja.c cVar = i11 == null ? null : (ja.c) i11.f12338a;
            int d10 = (cVar == null || !TextUtils.isEmpty(str)) ? 0 : cVar.d();
            boolean z13 = !this.f2747m0.W1(G8);
            androidx.fragment.app.l0 x10 = L0().q().x(true);
            int i12 = x7.i.f12767a;
            int i13 = x7.i.f12773g;
            x10.v(i12, i13, i13, x7.i.f12768b).c(g6.i.f6228a, tb.k0.class, tb.k0.A3(str, G8, str2, d10, z10, z11, this.U0, z12, z13), "UrlInputFragment").g(null).i();
        }
    }

    public final void cb(final HttpAuthHandler httpAuthHandler, final String str, String str2) {
        final String str3 = "https://" + str;
        L0().y1("url", this, new androidx.fragment.app.i0() { // from class: c8.f6
            @Override // androidx.fragment.app.i0
            public final void a(String str4, Bundle bundle) {
                s6.h4(s6.this, httpAuthHandler, str, str3, str4, bundle);
            }
        });
        gb.t3(str3).f3(L0(), null);
    }

    @Override // c8.wa
    public r4.a d() {
        o4.a aVar = this.L0;
        if (aVar == null) {
            return null;
        }
        return aVar.d();
    }

    @Override // e8.c0.a
    public void d0(t4.b bVar) {
        o4.a aVar;
        if (bVar == null || (aVar = this.L0) == null) {
            return;
        }
        int i10 = aVar.i();
        for (int i11 = 0; i11 < i10; i11++) {
            r4.a k10 = this.L0.k(i11);
            if (k10 != null && k10.p() == bVar) {
                this.f2747m0.C0(i11);
                return;
            }
        }
    }

    public boolean d8(KeyEvent keyEvent) {
        if (keyEvent == null) {
            return false;
        }
        boolean k92 = k9();
        int keyCode = keyEvent.getKeyCode();
        int action = keyEvent.getAction();
        if (k92) {
            if (action == 0) {
                return z9(keyCode, keyEvent);
            }
            if (action == 1) {
                return A9(keyCode, keyEvent);
            }
            return false;
        }
        if (action != 0 || keyCode != 111) {
            return false;
        }
        L0().e1();
        return true;
    }

    public final void d9() {
        if (this.f2763u0 == null) {
            this.f2763u0 = (com.tuyafeng.support.widget.a) new h6.a(new com.tuyafeng.support.widget.a(I()), new FrameLayout.LayoutParams(-1, -2)).l();
            mark.via.common.widget.g0 g0Var = (mark.via.common.widget.g0) new h6.a(new mark.via.common.widget.g0(I()), new FrameLayout.LayoutParams(-1, g6.f.d(I(), x7.n.f12814b))).l();
            this.f2765v0 = g0Var;
            this.f2763u0.addView(g0Var);
            this.f2763u0.setDragDistance(g6.y.h(I(), 84.0f));
            this.f2763u0.g(new a.b() { // from class: c8.x1
                @Override // com.tuyafeng.support.widget.a.b
                public final void a(float f10, boolean z10) {
                    s6.J5(s6.this, f10, z10);
                }
            });
            this.f2765v0.setOnItemClickListener(this.F1);
            this.f2765v0.setOnItemLongClickListener(this.I1);
        }
    }

    public final void da(String str) {
        Intent f10 = z8.f1.f(I(), str);
        if (f10 == null) {
            g6.n.q(I(), x7.u.f13167j9);
            return;
        }
        try {
            N2(f10);
        } catch (ActivityNotFoundException unused) {
            g6.n.q(I(), x7.u.f13167j9);
        }
    }

    public final void db() {
        int i10 = this.W0;
        x0().q().c(x7.p.C, f8.q.class, f8.d.f().g(((i10 == 1 || i10 == 4) ? 48 : 80) | 8388613).j(B8()).a(), f8.q.f6020u0).g(null).i();
        S8();
    }

    @Override // c8.wa
    public int e(int i10) {
        return this.L0.e(i10);
    }

    @Override // c8.wa
    public void e0(final String[] strArr, String str) {
        if (strArr == null || strArr.length == 0) {
            B(false);
        } else if (strArr.length == 1) {
            N7(strArr[0], str);
        } else {
            w5.k.l(I()).e0(E8()).G(strArr, new AdapterView.OnItemClickListener() { // from class: c8.s5
                @Override // android.widget.AdapterView.OnItemClickListener
                public final void onItemClick(AdapterView adapterView, View view, int i10, long j10) {
                    s6.H3(s6.this, strArr, adapterView, view, i10, j10);
                }
            }, new AdapterView.OnItemLongClickListener() { // from class: c8.t5
                @Override // android.widget.AdapterView.OnItemLongClickListener
                public final boolean onItemLongClick(AdapterView adapterView, View view, int i10, long j10) {
                    return s6.l6(s6.this, strArr, adapterView, view, i10, j10);
                }
            }).f0();
        }
    }

    public final void e8(mark.via.download.e eVar) {
        if (eVar == null || eVar.d() == null || eVar.h() == null) {
            return;
        }
        String h10 = eVar.h();
        if (this.O0.h()) {
            if (!URLUtil.isNetworkUrl(h10)) {
                g6.n.q(I(), x7.u.M1);
                return;
            } else if (this.O0.c(I(), eVar.h(), eVar.d(), eVar.i(), eVar.e()) > 0) {
                g6.n.r(I(), x7.u.f13050b4, x7.u.yh, new View.OnClickListener() { // from class: c8.o1
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        r0.O0.i(s6.this.I());
                    }
                });
                return;
            } else {
                g6.n.q(I(), x7.u.R3);
                return;
            }
        }
        if (!this.O0.g()) {
            f8(eVar);
        } else if (URLUtil.isNetworkUrl(h10)) {
            ((autodispose2.n) this.O0.b(null, h10, eVar.d()).z(w6.b.b()).I(u8.b.a(b1()))).a(new a7.e() { // from class: c8.q1
                @Override // a7.e
                public final void accept(Object obj) {
                    g6.n.g(s6.this.I(), "Download message", (String) obj, null);
                }
            }, new a7.e() { // from class: c8.r1
                @Override // a7.e
                public final void accept(Object obj) {
                    s6.k4(s6.this, (Throwable) obj);
                }
            });
        } else {
            g6.n.q(I(), x7.u.M1);
        }
    }

    public final void e9() {
        if (this.f2769x0 == null) {
            mark.via.common.widget.n0 n0Var = (mark.via.common.widget.n0) new h6.a(new mark.via.common.widget.n0(I()), new FrameLayout.LayoutParams(-1, g6.f.d(I(), x7.n.F))).l();
            this.f2769x0 = n0Var;
            n0Var.setOnItemClickListener(this.F1);
            this.f2769x0.setOnItemLongClickListener(this.I1);
            this.f2769x0.setOnDragListener(new View.OnDragListener() { // from class: c8.g1
                @Override // android.view.View.OnDragListener
                public final boolean onDrag(View view, DragEvent dragEvent) {
                    return s6.m6(s6.this, view, dragEvent);
                }
            });
            this.U0 = -1;
        }
    }

    public final void ea(final Message message) {
        final t4.b p10;
        if (message == null) {
            return;
        }
        final WebView.WebViewTransport webViewTransport = (WebView.WebViewTransport) message.obj;
        if (webViewTransport == null) {
            message.sendToTarget();
            return;
        }
        final String G8 = G8();
        this.f2747m0.i1("", true);
        r4.a K0 = this.f2747m0.K0();
        if (K0 == null || (p10 = K0.p()) == null) {
            message.sendToTarget();
        } else {
            p10.post(new Runnable() { // from class: c8.u1
                @Override // java.lang.Runnable
                public final void run() {
                    s6.f5(t4.b.this, G8, webViewTransport, message);
                }
            });
        }
    }

    public final void eb() {
        if (R8()) {
            return;
        }
        x0().y1("menu_result", b1(), new androidx.fragment.app.i0() { // from class: c8.j4
            @Override // androidx.fragment.app.i0
            public final void a(String str, Bundle bundle) {
                s6.b3(s6.this, str, bundle);
            }
        });
        int i10 = this.W0 == 1 ? 48 : 80;
        i8.k.w3(G8(), E8(), B8(), i10 | 8388613).f3(x0(), null);
    }

    @Override // r4.f
    public void f(r4.a aVar, int i10) {
        mark.via.common.widget.t tVar = this.A0;
        if (tVar == null) {
            return;
        }
        tVar.t(i10);
    }

    @Override // e8.i.a
    public boolean f0(String str) {
        return u(str);
    }

    public final void f8(final mark.via.download.e eVar) {
        if (eVar == null || eVar.d() == null || eVar.h() == null) {
            return;
        }
        final String x10 = this.f2749n0.x();
        ((autodispose2.r) x6.o.g(new Callable() { // from class: c8.e2
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return s6.j5(s6.this, eVar, x10);
            }
        }).l(g7.a.c()).j(w6.b.b()).m(u8.b.a(b1()))).a(new a7.e() { // from class: c8.f2
            @Override // a7.e
            public final void accept(Object obj) {
                s6.B4(s6.this, eVar, (w.d) obj);
            }
        }, new x7.g0());
    }

    public final void fa(int i10) {
        int i11 = 0;
        switch (i10) {
            case 1:
                ka();
                break;
            case 2:
            case 3:
                z8.b0.V(C8(), i10 != 2 ? 1 : 0);
                break;
            case 4:
                fb();
                ba();
                break;
            case 5:
                this.f2747m0.j1(null, true);
                break;
            case 6:
                J7();
                break;
            case 7:
            case 8:
                X9(i10 == 7);
                break;
            case 9:
                this.f2747m0.B0();
                break;
            case 10:
            case 11:
                int L0 = this.f2747m0.L0() + (i10 == 10 ? -1 : 1);
                int i12 = this.L0.i();
                if (L0 < 0) {
                    i11 = i12 - 1;
                } else if (L0 < i12) {
                    i11 = L0;
                }
                this.f2747m0.X1(i11);
                R8();
                break;
            case 12:
            case 13:
                if (i10 != 12) {
                    J8();
                    break;
                } else {
                    I8();
                    break;
                }
            case 14:
                if (!R8()) {
                    Ya();
                    break;
                }
                break;
            case 15:
                this.f2747m0.Z1();
                break;
            case 16:
                ra();
                break;
            case 17:
            case 18:
                z8.b0.V(C8(), i10 != 17 ? 3 : 2);
                break;
            case 19:
                this.f2747m0.P1();
                break;
            case 20:
                this.f2747m0.i2();
                break;
            case 21:
            case 22:
                u8(i10 == 21);
                break;
            case 23:
                if (!R8()) {
                    nb();
                    break;
                }
                break;
            case 24:
                ja(d());
                break;
            case 25:
                vb();
                break;
            case 26:
                g6.i.g(this, hb.o6.class);
                break;
            case 27:
                i8(d());
                break;
            case 28:
                Q9();
                break;
            case 29:
                P9();
                break;
            case 30:
                K9();
                break;
        }
    }

    public final void fb() {
        if (this.f2756q1 || this.X0 == 0 || this.B1) {
            return;
        }
        this.f2756q1 = true;
        boolean z10 = this.f2771y0.getChildCount() > 0;
        int height = this.f2771y0.getHeight();
        int height2 = this.f2767w0.getHeight();
        if (height > 0) {
            x.r.c(this.f2753p0).h(height).d(180L).e(x8.h.b()).f();
            x.r.c(this.f2771y0).h(0.0f).d(180L).e(x8.h.b()).j(new Runnable() { // from class: c8.t3
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.f2771y0.setVisibility(0);
                }
            }).f();
            if (z10) {
                this.f2755q0.setTranslationY(-height);
                x.r.c(this.f2755q0).h(0.0f).d(180L).e(x8.h.b()).f();
            }
        }
        if (height2 > 0) {
            x.r.c(this.f2767w0).h(0.0f).j(new Runnable() { // from class: c8.u3
                @Override // java.lang.Runnable
                public final void run() {
                    s6.this.f2767w0.setVisibility(0);
                }
            }).d(180L).e(x8.h.b()).f();
            mark.via.common.widget.m mVar = this.B0;
            if (mVar != null) {
                mVar.setTranslationY(height2);
                x.r.c(this.B0).h(0.0f).d(180L).e(x8.h.b()).f();
            }
            mark.via.common.widget.f fVar = this.C0;
            if (fVar != null && fVar.getVisibility() == 0) {
                this.C0.setTranslationY(height2);
                x.r.c(this.C0).h(0.0f).d(180L).e(x8.h.b()).f();
            }
            if (!z10) {
                this.f2755q0.setTranslationY(height2);
                x.r.c(this.f2755q0).h(0.0f).d(180L).e(x8.h.b()).f();
            }
        }
        ha(true);
        S8();
    }

    @Override // c8.wa
    public void g(r4.g gVar, int i10, boolean z10) {
        r4.a d10 = this.L0.d();
        r4.a g10 = this.L0.g(gVar, i10, z10);
        if (this.f2750n1) {
            g10.x();
        }
        if (gVar instanceof na.g) {
            this.f2747m0.o0(((na.g) gVar).c(), g10 == null ? -1 : g10.getId(), z10);
        }
        if (g10 == null || !z10 || d10 == null || d10.q()) {
            return;
        }
        this.f2747m0.M1(d10);
    }

    @Override // e8.n0.a
    public void g0(String str, String str2) {
        if (!u9.d.k(I(), str2)) {
            this.f2747m0.s0();
        }
        if (this.f2747m0.W1(str2)) {
            t9.e.d(I(), str2, z8.b0.G(str, str2));
        }
    }

    public final void g8(String str) {
        if (g6.p.f(str)) {
            return;
        }
        Xa(new e.b().j(str).k(this.f2749n0.H1()).c("attachment").g(URLUtil.isNetworkUrl(str) ? "image/*" : null).i(G8()).d(-1L).b());
    }

    public final void g9() {
        c9();
        c5.b r10 = c5.b.r(I());
        this.P0 = r10;
        if (!r10.o()) {
            this.P0.k();
        }
        this.O0 = mark.via.download.j1.e();
        this.Z0 = g6.y.E(I());
        this.A1 = R0().getConfiguration().orientation;
        this.N0 = new GestureDetector(j0(), new o());
        o4.c cVar = new o4.c(I());
        this.L0 = cVar;
        cVar.l(new p());
        this.L0.l(new e8.n0(this.f2749n0, this));
        this.L0.l(new e8.e0());
        this.L0.l(new e8.j(d8.d.c(), this));
        this.L0.l(new e8.k(this));
        this.L0.l(new e8.l(I(), this));
        this.L0.l(new e8.c0(this));
        this.L0.l(new e8.i(pa.r.k(), this.f2749n0, this));
        this.L0.l(new e8.h0(this.f2749n0));
        this.f2748m1 = new q();
        this.L0.l(new e8.i0(this));
        this.L0.l(new e8.b0());
        e8.m mVar = new e8.m();
        mVar.G(new r());
        this.L0.l(mVar);
        this.L0.l(new e8.k0(d8.g.c(), this.f2749n0, this));
        this.L0.l(new e8.y0(pa.r.k(), this.f2749n0, new s()));
        this.L0.r(this);
    }

    public final void ga() {
        String d10 = g6.n.d(I());
        if (d10 == null || d10.isEmpty()) {
            return;
        }
        final List e10 = i6.g0.f6993a.e(d10);
        if (e10.size() > 1) {
            w5.k.l(I()).d0(x7.u.f13324v3).J(d10).F((String[]) e10.toArray(new String[0]), new AdapterView.OnItemClickListener() { // from class: c8.d0
                @Override // android.widget.AdapterView.OnItemClickListener
                public final void onItemClick(AdapterView adapterView, View view, int i10, long j10) {
                    s6.this.f2747m0.i1((String) e10.get(i10), true);
                }
            }).V(x7.u.f13069c9, new k.m() { // from class: c8.e0
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.U3(s6.this, e10, view, pVar);
                }
            }).N(R.string.cancel, null).f0();
            return;
        }
        if (!e10.isEmpty()) {
            d10 = (String) e10.get(0);
        }
        Da(d10);
    }

    @Override // e8.k0.a
    public void h0(int i10) {
        yb(i10, true);
    }

    public final void h8(final String str, final String str2, final int i10) {
        x6.o i11;
        if (i10 == 0) {
            return;
        }
        i6.i0 i0Var = i6.i0.f7006a;
        if (i0Var.k(str2)) {
            i11 = x6.o.g(new Callable() { // from class: c8.x
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return s6.g5(s6.this, str2, str);
                }
            });
        } else {
            if (!i0Var.s(str)) {
                g6.n.q(I(), x7.u.M1);
                return;
            }
            String g10 = z8.v0.g(str);
            String c10 = mark.via.download.i1.c(str, "image/*");
            String b10 = l5.c.b(c10);
            if (b10 != null) {
                g10 = g10 + "." + b10;
            }
            final File file = new File(z8.c1.k(I(), "download", g10));
            final g5.c cVar = new g5.c();
            cVar.J(file.getName());
            cVar.S(str);
            cVar.M(G8());
            cVar.I(c10);
            cVar.N(true);
            cVar.x(1);
            cVar.P(80);
            cVar.C(Uri.fromFile(file));
            i11 = x6.o.g(this.P0.l(cVar)).i(new a7.f() { // from class: c8.y
                @Override // a7.f
                public final Object apply(Object obj) {
                    return s6.j4(g5.c.this, file, (m5.j) obj);
                }
            });
        }
        ((autodispose2.r) i11.l(g7.a.c()).j(w6.b.b()).m(u8.b.a(b1()))).b(new a7.e() { // from class: c8.z
            @Override // a7.e
            public final void accept(Object obj) {
                s6.a6(s6.this, str, i10, (x5.a) obj);
            }
        });
    }

    public final void h9(String str) {
        new z8.t2(this).o(str);
    }

    public final void ha(boolean z10) {
        if (this.f2751o0.f2444m.getChildCount() != 1) {
            return;
        }
        final FrameLayout frameLayout = this.f2751o0.f2444m;
        ViewGroup.LayoutParams layoutParams = ((ViewGroup) frameLayout.getChildAt(0)).getChildAt(0).getLayoutParams();
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            boolean z11 = (((FrameLayout.LayoutParams) layoutParams).gravity & 80) == 80;
            int height = this.f2771y0.getHeight();
            int height2 = this.f2767w0.getHeight();
            if (!z10) {
                x.r.c(frameLayout).h(z11 ? height2 : -height).d(180L).e(x8.h.b()).i(new Runnable() { // from class: c8.g6
                    @Override // java.lang.Runnable
                    public final void run() {
                        frameLayout.setTranslationY(0.0f);
                    }
                }).f();
            } else {
                frameLayout.setTranslationY(z11 ? height2 : -height);
                x.r.c(frameLayout).h(0.0f).d(180L).e(x8.h.b()).f();
            }
        }
    }

    public final void hb(final String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        if (str.length() > 1024) {
            g6.n.r(I(), x7.u.f13328v7, x7.u.f13281s, new View.OnClickListener() { // from class: c8.w0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    g6.n.a(s6.this.I(), str, x7.u.ig);
                }
            });
        } else {
            yb.q3(str).f3(x0(), null);
        }
    }

    @Override // c8.wa
    public int i() {
        o4.a aVar = this.L0;
        if (aVar == null) {
            return 0;
        }
        return aVar.i();
    }

    public final void i8(r4.a aVar) {
        int e10;
        if (aVar != null && (e10 = e(aVar.getId())) >= 0) {
            this.f2747m0.h1(new r4.b(aVar.b()), true, e10 + 1);
        }
    }

    public final boolean i9(String str) {
        return str == null || str.isEmpty() || !str.equals(this.f2740f1);
    }

    public final void ia() {
        X7(C8());
    }

    public final void ib(j8.t tVar, boolean z10) {
        if (a1() == null) {
            return;
        }
        if (tVar == null || this.f2743i1 == null) {
            if (this.f2744j1 != null) {
                Bundle bundle = new Bundle();
                bundle.putInt("y", (int) this.f2744j1.getTranslationY());
                v5.b.d().e(mark.via.common.widget.k1.class.getName(), bundle);
                x.r.c(this.f2744j1).a(0.0f).d(100L).i(new Runnable() { // from class: c8.t4
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.u3(s6.this);
                    }
                }).f();
                return;
            }
            return;
        }
        if (z10 && this.f2744j1 != null) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt("y", (int) this.f2744j1.getTranslationY());
            v5.b.d().e(mark.via.common.widget.k1.class.getName(), bundle2);
            ViewGroup viewGroup = (ViewGroup) this.f2744j1.getParent();
            if (viewGroup != null) {
                viewGroup.removeView(this.f2744j1);
            }
            this.f2744j1 = null;
        }
        if (this.f2744j1 == null) {
            mark.via.common.widget.k1 k1Var = (mark.via.common.widget.k1) new h6.a(new mark.via.common.widget.k1(I()), new RelativeLayout.LayoutParams(-2, -2)).l();
            this.f2744j1 = k1Var;
            k1Var.setCallback(new k1.a() { // from class: c8.u4
                @Override // mark.via.common.widget.k1.a
                public final void a(int i10) {
                    s6.u5(s6.this, i10);
                }
            });
            this.f2744j1.setAlpha(0.0f);
            this.f2773z0.addView(this.f2744j1);
            Bundle c10 = v5.b.d().c(mark.via.common.widget.k1.class.getName());
            int i10 = c10 != null ? c10.getInt("y", -1) : -1;
            if (i10 == -1) {
                i10 = this.f2773z0.getHeight() / 2;
            }
            this.f2744j1.setTranslationY(i10);
            x.r.c(this.f2744j1).a(1.0f).d(100L).f();
        }
        pc.a.a("playing: %s", Boolean.valueOf(tVar.h()));
        this.f2744j1.setPlaying(tVar.h());
    }

    @Override // c8.wa
    public void j(int i10) {
        r4.a d10 = d();
        if (!this.L0.j(i10) || d10 == null || d10.q()) {
            return;
        }
        this.f2747m0.M1(d10);
    }

    public final void j8(String str) {
        k8(str, "");
    }

    public final boolean j9() {
        return this.f2741g1 > 0;
    }

    public final void ja(r4.a aVar) {
        t4.b p10 = aVar == null ? null : aVar.p();
        if (Build.VERSION.SDK_INT <= 19 || p10 == null || !p10.isShown()) {
            return;
        }
        final String url = p10.getUrl();
        if (!this.f2747m0.e1(url)) {
            g6.n.q(I(), x7.u.N1);
            return;
        }
        if (this.G1 == null) {
            this.G1 = j8.c.n(I());
            j8.d dVar = new j8.d() { // from class: c8.m4
                @Override // j8.d
                public final void a(j8.t tVar) {
                    s6.this.ib(tVar, false);
                }
            };
            this.f2742h1 = dVar;
            this.G1.b(dVar);
            this.G1.g().g(this.f2749n0.O());
        }
        int e10 = this.G1.g().e();
        if (e10 != 0 && e10 != 1 && e10 != 2) {
            g6.n.q(I(), x7.u.Dg);
            return;
        }
        g6.n.q(I(), x7.u.Ch);
        final String replace = UUID.randomUUID().toString().replace("-", "");
        final String title = p10.getTitle();
        final int i10 = 0;
        i6.c0.f6985a.o(new i6.e(p10), new q7.l() { // from class: c8.n4
            @Override // q7.l
            public final Object invoke(Object obj) {
                return s6.B3(s6.this, replace, url, title, i10, (String) obj);
            }
        });
    }

    public final void jb(String str) {
        if (g6.i.d(this)) {
            return;
        }
        if (u9.d.m(I(), str)) {
            str = null;
        }
        ua.y.l3(str).f3(x0(), ua.y.class.getSimpleName());
    }

    @Override // c8.wa
    public int k() {
        return this.L0.m();
    }

    @Override // c8.wa
    public void k0(String str) {
        w5.k N = w5.k.l(I()).d0(x7.u.f13046b0).f(0, str, x7.u.f13122g6, 1).V(R.string.ok, new k.m() { // from class: c8.i5
            @Override // w5.k.m
            public final void a(View view, k.p pVar) {
                s6.C4(s6.this, view, pVar);
            }
        }).N(R.string.cancel, null);
        if (Build.VERSION.SDK_INT >= 21) {
            N.w(x7.u.f13253pb, this.f2749n0.v().p());
        }
        N.f0();
    }

    public final void k8(final String str, final String str2) {
        if (str == null || u9.d.m(I(), str)) {
            V7("https://", "");
            return;
        }
        if (str2 == null) {
            str2 = X0(x7.u.Qg);
        }
        ((autodispose2.m) x6.f.h(new Callable() { // from class: c8.k4
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return s6.w4(str, str2);
            }
        }).n(g7.a.c()).k(w6.b.b()).p(u8.b.a(b1()))).a(new a7.e() { // from class: c8.l4
            @Override // a7.e
            public final void accept(Object obj) {
                s6.H5(s6.this, (o9.b) obj);
            }
        }, new x7.c0());
    }

    public final boolean k9() {
        return L0().u0() == 0;
    }

    public final void ka() {
        r4.a d10 = this.L0.d();
        if (R8() || d10 == null) {
            return;
        }
        d8.g.c().e(d10.getUrl());
        d10.c();
    }

    public final void kb() {
        if (this.f2751o0.l()) {
            this.f2753p0.setImportantForAccessibility(4);
            z8.l.c(this.B0);
        }
    }

    public final void l8(String str) {
        L0().y1("bookmarkDialogResult2", this, new androidx.fragment.app.i0() { // from class: c8.p5
            @Override // androidx.fragment.app.i0
            public final void a(String str2, Bundle bundle) {
                s6.Y3(s6.this, str2, bundle);
            }
        });
        b8.n.m3(str).f3(x0(), b8.n.class.getSimpleName());
    }

    public final void l9() {
        L0().y1("result", this, new androidx.fragment.app.i0() { // from class: c8.p4
            @Override // androidx.fragment.app.i0
            public final void a(String str, Bundle bundle) {
                s6.C3(s6.this, str, bundle);
            }
        });
    }

    public final void la(boolean z10) {
        r4.a d10 = this.L0.d();
        if (R8() || d10 == null) {
            return;
        }
        String m10 = i6.h.f6994a.m(d10.getUrl(), z10 | this.Z0);
        if (m10 == null || m10.isEmpty()) {
            d10.c();
        } else {
            d8.g.c().e(m10);
            d10.v(m10);
        }
    }

    public final void lb() {
        w5.k.l(I()).d0(x7.u.V1).J(z8.b0.t(I(), A8())).V(R.string.ok, null).f0();
    }

    @Override // o8.c
    public void m(FragmentManager fragmentManager, Fragment fragment) {
        if (fragment instanceof tb.k0) {
            H9((tb.k0) fragment);
        } else if (fragment instanceof qa.e1) {
            u9((qa.e1) fragment);
        }
    }

    public final void m8(String str) {
        n8(str, null);
    }

    public final void m9(String str) {
        r4.a d10 = this.L0.d();
        if (R8() || d10 == null || str == null || str.isEmpty()) {
            return;
        }
        d10.v(str);
    }

    public final void ma() {
        final String G8 = G8();
        if (i6.i0.f7006a.s(G8)) {
            final int[] iArr = {1, 2, 4};
            w5.k.l(I()).d0(x7.u.Oa).a0(new String[]{X0(x7.u.Ja), X0(x7.u.Ha), X0(x7.u.Ia)}, -1).i("", X0(x7.u.La), 1).V(R.string.ok, new k.m() { // from class: c8.a0
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.T3(s6.this, iArr, G8, view, pVar);
                }
            }).N(R.string.cancel, null).f0();
        }
    }

    public final void mb() {
        String G8 = G8();
        String F8 = F8(G8);
        i6.i0 i0Var = i6.i0.f7006a;
        boolean s10 = i0Var.s(G8);
        if (!s10 && G8 != null && G8.length() > 0) {
            int length = G8.length();
            G8 = z8.w2.f(G8);
            if (length != G8.length()) {
                F8 = i0Var.f(G8);
            }
        }
        int i10 = ((!s10 || A8() == null) ? 0 : 1) | (s10 && this.f2747m0.X0(G8) ? 2 : 0);
        int i11 = this.W0;
        x0().q().c(x7.p.C, f8.w.class, f8.d.f().g(((i11 == 2 || i11 == 3) ? 80 : 48) | 8388611).j(B8()).i(this.V0 && P8()).e("title", F8).e("url", G8).d("flag", i10).a(), null).g(null).i();
        kb();
        S8();
    }

    @Override // c8.wa
    public void n(int i10) {
        g6.n.q(I(), i10);
    }

    public final void n8(String str, String str2) {
        if (g6.i.d(this)) {
            return;
        }
        L0().y1("fav_result", this, new androidx.fragment.app.i0() { // from class: c8.f1
            @Override // androidx.fragment.app.i0
            public final void a(String str3, Bundle bundle) {
                s6.I5(s6.this, str3, bundle);
            }
        });
        qa.h0.E3(str, str2).f3(x0(), qa.h0.class.getSimpleName());
    }

    public final void n9(int i10, int i11, String str, String str2, String str3) {
        o9(i10, i11, str, str2, str3, false);
    }

    public final void na(final mark.via.download.e eVar) {
        this.N1 = null;
        String x10 = this.f2749n0.x();
        if (z8.b1.o(x10)) {
            this.N1 = eVar;
            final Uri parse = Uri.parse(x10);
            w5.k.l(I()).e0(X0(x7.u.Wf)).J(X0(x7.u.f13054b8)).V(R.string.ok, new k.m() { // from class: c8.r
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.p3(s6.this, eVar, parse, view, pVar);
                }
            }).N(R.string.cancel, null).f0();
            return;
        }
        int i10 = Build.VERSION.SDK_INT;
        if (i10 < 23 || i10 >= 29) {
            return;
        }
        this.N1 = eVar;
        try {
            this.P1.a("android.permission.WRITE_EXTERNAL_STORAGE");
        } catch (Exception e10) {
            pc.a.i(e10);
        }
    }

    public final void nb() {
        x0().q().c(x7.p.C, f8.l0.class, f8.d.f().g((this.W0 == 1 ? 48 : 80) | 8388613).j(B8()).i(this.V0 && P8()).d("max_height", this.f2751o0.f2444m.getHeight() - g6.y.h(I(), 16.0f)).a(), null).g(null).i();
        kb();
        S8();
    }

    @Override // e8.i0.a
    public void o(WebView webView) {
        if (webView == null) {
            return;
        }
        s4.b.g(webView, "javascript:(function(){ window.__VIA_SECRET__='__SECRET__' })();".replace("__SECRET__", this.f2740f1));
        String Y0 = this.f2749n0.Y0();
        if (Y0 == null || Y0.isEmpty()) {
            return;
        }
        s4.b.g(webView, ab.a(I(), "/" + Y0));
    }

    public final void o8() {
        final FragmentManager L0 = L0();
        L0.y1("edit_text_result", this, new androidx.fragment.app.i0() { // from class: c8.v0
            @Override // androidx.fragment.app.i0
            public final void a(String str, Bundle bundle) {
                s6.V3(s6.this, L0, str, bundle);
            }
        });
        g6.i.h(this, hb.i1.class, hb.i1.e3(X0(x7.u.N2), this.f2749n0.w0(), X0(x7.u.N2), true));
    }

    /* JADX WARN: Code restructure failed: missing block: B:47:0x00a2, code lost:
    
        if (r0 != 11) goto L48;
     */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0234  */
    /* JADX WARN: Removed duplicated region for block: B:174:0x02e4  */
    /* JADX WARN: Removed duplicated region for block: B:176:0x02f6  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x030d  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x034a  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x03dc  */
    /* JADX WARN: Removed duplicated region for block: B:80:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x03c0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void o9(final int i10, final int i11, final String str, final String str2, final String str3, boolean z10) {
        boolean z11;
        int[] z12;
        ArrayList arrayList;
        this.f2746l1 = !TextUtils.isEmpty(str);
        final String G8 = G8();
        final int d10 = u9.d.d(I(), G8);
        if (d10 == 0 && str2 != null) {
            g8(str2);
            return;
        }
        if (C8() == null) {
            return;
        }
        if (TextUtils.isEmpty(str) && TextUtils.isEmpty(str2)) {
            return;
        }
        if (d10 == 1 && str != null && str.equals(G8)) {
            return;
        }
        if (str2 != null && !str2.isEmpty() && d10 == 13) {
            g8(str2);
            return;
        }
        if (d10 == -1 && this.f2759s0 == null && this.f2757r0 == null) {
            qb(i10, i11);
        }
        ArrayList arrayList2 = new ArrayList();
        if (!this.f2750n1 && URLUtil.isNetworkUrl(str)) {
            arrayList2.add(new k.l(0, X0(x7.u.Q)));
            arrayList2.add(new k.l(1, X0(x7.u.R)));
        }
        int i12 = 2;
        if (d10 == -1) {
            if (!TextUtils.isEmpty(str2)) {
                i6.i0 i0Var = i6.i0.f7006a;
                if (i0Var.s(str2) || i0Var.k(str2) || i0Var.l(str2)) {
                    z11 = true;
                    if (!TextUtils.isEmpty(str2)) {
                        arrayList2.add(new k.l(2, X0(x7.u.f13172k0)));
                        arrayList2.add(new k.l(38, X0(x7.u.B)));
                        arrayList2.add(new k.l(6, X0(x7.u.f13032a0)));
                        if (z11) {
                            arrayList2.add(new k.l(33, X0(x7.u.f13254pc)));
                        }
                        if (URLUtil.isNetworkUrl(str2)) {
                            arrayList2.add(new k.l(7, X0(x7.u.Kb)));
                        }
                        if (i6.i0.f7006a.s(G8) && this.f2747m0.e1(G8)) {
                            arrayList2.add(new k.l(8, X0(x7.u.U)));
                        }
                    }
                    arrayList2.add(new k.l(22, X0(x7.u.S)));
                    if (i6.i0.f7006a.s(G8) && this.f2747m0.b1(G8) && this.f2747m0.e1(G8)) {
                        arrayList2.add(new k.l(23, X0(x7.u.L)));
                    }
                    if (!TextUtils.isEmpty(str3)) {
                        arrayList2.add(new k.l(29, X0(x7.u.f13307u)));
                    }
                    if (z11) {
                        arrayList2.add(new k.l(34, X0(x7.u.f13345wb)));
                    }
                }
            }
            z11 = false;
            if (!TextUtils.isEmpty(str2)) {
            }
            arrayList2.add(new k.l(22, X0(x7.u.S)));
            if (i6.i0.f7006a.s(G8)) {
                arrayList2.add(new k.l(23, X0(x7.u.L)));
            }
            if (!TextUtils.isEmpty(str3)) {
            }
            if (z11) {
            }
        } else if (d10 != 1) {
            if (d10 != 2) {
                if (d10 != 3) {
                    if (d10 != 6) {
                        if (d10 == 7) {
                            arrayList2.add(new k.l(18, X0(x7.u.f13346x)));
                            i12 = 1;
                        } else if (d10 != 10) {
                        }
                    }
                    int size = arrayList2.size();
                    if (d10 == 6 && this.f2747m0.b1(str)) {
                        boolean v02 = this.f2747m0.v0(str);
                        boolean w02 = this.f2747m0.w0(str);
                        if (v02 || w02 || this.f2747m0.T1(str)) {
                            arrayList2.add(new k.l(v02 ? 25 : 24, X0(v02 ? x7.u.f13130h0 : x7.u.f13129h)));
                            arrayList2.add(new k.l(w02 ? 27 : 26, X0(w02 ? x7.u.f13144i0 : x7.u.f13143i)));
                        }
                    }
                    if (d10 == 10) {
                        arrayList2.add(new k.l(19, X0(x7.u.V)));
                    }
                    arrayList2.add(new k.l(20, X0(x7.u.A)));
                    arrayList2.add(new k.l(21, X0(x7.u.f13359y)));
                    i12 = arrayList2.size() - size;
                } else {
                    arrayList2.add(new k.l(16, X0(x7.u.f13346x)));
                    arrayList2.add(new k.l(17, X0(x7.u.f13359y)));
                }
                if (!TextUtils.isEmpty(str) && !z8.w2.t(str) && !z8.w2.z(str) && !i6.i0.f7006a.l(str)) {
                    arrayList2.add(new k.l(3, X0(x7.u.f13281s)));
                    arrayList2.add(new k.l(31, X0(x7.u.f13074d0)));
                }
                z12 = this.f2749n0.z1();
                if (z12.length <= 0) {
                    ArrayList arrayList3 = new ArrayList();
                    for (int size2 = arrayList2.size() - 1; size2 >= 0; size2--) {
                        if (g6.a.b(z12, ((k.l) arrayList2.get(size2)).a())) {
                            arrayList3.add(0, (k.l) arrayList2.remove(size2));
                        }
                        if (arrayList3.size() == z12.length) {
                            break;
                        }
                    }
                    if (z10) {
                        if (!arrayList3.isEmpty()) {
                            arrayList3.add(new k.l(37, X0(x7.u.R2)));
                        }
                        arrayList2 = arrayList3;
                    } else if (!arrayList3.isEmpty()) {
                        arrayList2.add(new k.l(36, X0(x7.u.f13264q8)));
                    } else if (arrayList2.size() > i12) {
                        arrayList2.add(new k.l(37, X0(x7.u.R2)));
                    }
                } else if (arrayList2.size() > i12) {
                    arrayList2.add(new k.l(37, X0(x7.u.R2)));
                }
                arrayList = arrayList2;
                if (arrayList.isEmpty()) {
                    w5.k.l(I()).C(arrayList, new AdapterView.OnItemClickListener() { // from class: c8.r0
                        @Override // android.widget.AdapterView.OnItemClickListener
                        public final void onItemClick(AdapterView adapterView, View view, int i13, long j10) {
                            s6.Z5(s6.this, str, str2, d10, i10, i11, G8, str3, adapterView, view, i13, j10);
                        }
                    }).U(new DialogInterface.OnDismissListener() { // from class: c8.s0
                        @Override // android.content.DialogInterface.OnDismissListener
                        public final void onDismiss(DialogInterface dialogInterface) {
                            s6.O4(s6.this, dialogInterface);
                        }
                    }).g0(i10, i11);
                    return;
                }
                return;
            }
            if (str != null && !str.isEmpty()) {
                int size3 = arrayList2.size();
                boolean p10 = z8.w2.p(str);
                if (str.charAt(str.length() - 1) != '=') {
                    arrayList2.add(new k.l(p10 ? 12 : 9, X0(x7.u.D)));
                    if (!p10) {
                        arrayList2.add(new k.l(10, X0(x7.u.f13087e)));
                    }
                    arrayList2.add(new k.l(p10 ? 13 : 11, X0(x7.u.f13346x)));
                }
                i12 = arrayList2.size() - size3;
                if (!TextUtils.isEmpty(str)) {
                    arrayList2.add(new k.l(3, X0(x7.u.f13281s)));
                    arrayList2.add(new k.l(31, X0(x7.u.f13074d0)));
                }
                z12 = this.f2749n0.z1();
                if (z12.length <= 0) {
                }
                arrayList = arrayList2;
                if (arrayList.isEmpty()) {
                }
            }
        } else if (str2 == null) {
            arrayList2.add(new k.l(32, X0(x7.u.Nc)));
            arrayList2.add(new k.l(14, X0(x7.u.D)));
            arrayList2.add(new k.l(15, X0(x7.u.f13346x)));
            i12 = 3;
            if (!TextUtils.isEmpty(str)) {
            }
            z12 = this.f2749n0.z1();
            if (z12.length <= 0) {
            }
            arrayList = arrayList2;
            if (arrayList.isEmpty()) {
            }
        }
        i12 = 0;
        if (!TextUtils.isEmpty(str)) {
        }
        z12 = this.f2749n0.z1();
        if (z12.length <= 0) {
        }
        arrayList = arrayList2;
        if (arrayList.isEmpty()) {
        }
    }

    public final void oa() {
        if (Build.VERSION.SDK_INT < 21 || this.X0 != 1) {
            return;
        }
        x.r.U(this.f2773z0);
    }

    public final void ob(boolean z10) {
        final String G8 = G8();
        if (!URLUtil.isNetworkUrl(G8)) {
            g6.n.q(I(), x7.u.M1);
            return;
        }
        final String g10 = z8.t1.g();
        boolean z11 = z8.c0.f() || z8.f.h();
        ArrayList arrayList = new ArrayList();
        if (z11) {
            if (z10) {
                arrayList.add(new k.l(6, X0(x7.u.Cg)));
            }
            arrayList.add(new k.l(1, X0(x7.u.yg)));
        }
        if (z10) {
            arrayList.add(new k.l(4, X0(x7.u.Ag)));
        }
        arrayList.add(new k.l(3, X0(x7.u.zg)));
        arrayList.add(new k.l(5, X0(x7.u.Bg)));
        w5.k.l(I()).d0(x7.u.f13116g0).C(arrayList, new AdapterView.OnItemClickListener() { // from class: c8.h1
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i10, long j10) {
                s6.z5(s6.this, G8, g10, adapterView, view, i10, j10);
            }
        }).f0();
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        int i10 = configuration.orientation;
        if (i10 != this.A1) {
            this.A1 = i10;
            pc.a.a("on configuration changed, orientation: %d", Integer.valueOf(i10));
            a8();
        }
        Ab();
    }

    @Override // e8.i.a
    public void onDownloadStart(String str, String str2, String str3, String str4, long j10) {
        String str5;
        int lastIndexOf;
        String r10;
        if (this.f2759s0 == null && o1()) {
            t4.b C8 = C8();
            if (str == null || C8 == null) {
                str5 = null;
            } else {
                str5 = C8.getUrl();
                if (str5 == null || str5.isEmpty() || str5.equals(str)) {
                    str5 = C8.getReferer() != null ? C8.getReferer() : null;
                }
                if (C8.getProgress() >= 100) {
                    C8.stopLoading();
                }
            }
            Bundle c10 = v5.b.d().c("dl");
            String string = c10 != null ? c10.getString(str, null) : null;
            if (string != null && !string.isEmpty() && (((lastIndexOf = string.lastIndexOf(46)) < 0 || lastIndexOf < string.length() - 11 || lastIndexOf == string.length() - 1) && (r10 = z8.c1.r(l5.b.b(str, str3, str4))) != null && r10.length() < 10 && !"bin".equals(r10))) {
                string = string + "." + r10;
            }
            Xa(new e.b().j(str).k(str2).c(str3).g(str4).i(str5).d(j10).e(string).a(z8(i6.i0.f7006a.f(str5))).b());
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:53:0x0022, code lost:
    
        if (r8 > 60) goto L19;
     */
    /* JADX WARN: Removed duplicated region for block: B:12:0x0043  */
    @Override // android.content.ComponentCallbacks2
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void onTrimMemory(int i10) {
        int i11;
        if (this.L0 == null) {
            return;
        }
        if (i10 > 15) {
            if (i10 <= 80) {
                if (i10 < 60) {
                    return;
                }
            }
            i11 = 3;
            pc.a.a("on trim memory, tab level: %d", Integer.valueOf(i11));
            while (r0.hasNext()) {
            }
        }
        if (i10 < 10) {
            return;
        }
        if (i10 <= 10) {
            i11 = 1;
            pc.a.a("on trim memory, tab level: %d", Integer.valueOf(i11));
            for (r4.a aVar : this.L0.c()) {
                if (aVar != null) {
                    if (i11 != 1) {
                        if (i11 == 2) {
                            aVar.m(aVar.d() ? 4 : 2);
                        } else if (i11 == 3) {
                            aVar.m(aVar.d() ? 2 : 1);
                        }
                    } else if (!aVar.d()) {
                        aVar.m(4);
                    }
                }
            }
        }
        i11 = 2;
        pc.a.a("on trim memory, tab level: %d", Integer.valueOf(i11));
        while (r0.hasNext()) {
        }
    }

    @Override // c8.wa
    public void p(final String str, final List list) {
        if (list == null || list.isEmpty()) {
            if (str == null || str.isEmpty()) {
                return;
            }
            w5.k.l(I()).d0(x7.u.f13324v3).J(str).V(x7.u.Mb, new k.m() { // from class: c8.l3
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.this.Da(str);
                }
            }).N(R.string.cancel, null).f0();
            return;
        }
        if (list.size() == 1) {
            this.f2747m0.i1((String) list.get(0), true);
        } else {
            w5.k.l(I()).d0(x7.u.f13324v3).J(str).F((String[]) list.toArray(new String[0]), new AdapterView.OnItemClickListener() { // from class: c8.m3
                @Override // android.widget.AdapterView.OnItemClickListener
                public final void onItemClick(AdapterView adapterView, View view, int i10, long j10) {
                    s6.this.f2747m0.i1((String) list.get(i10), true);
                }
            }).V(x7.u.f13069c9, new k.m() { // from class: c8.n3
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.Y4(s6.this, list, view, pVar);
                }
            }).N(R.string.cancel, null).f0();
        }
    }

    public final void p8() {
        if (C8() == null) {
            return;
        }
        m9(kb.a(y0()));
    }

    public final String p9(String str) {
        return "android.webkit.resource.AUDIO_CAPTURE".equals(str) ? Y0(x7.u.f13196la, X0(x7.u.f13168ja), X0(x7.u.f13182ka)) : "android.webkit.resource.VIDEO_CAPTURE".equals(str) ? Y0(x7.u.f13196la, X0(x7.u.f13140ha), X0(x7.u.f13154ia)) : str;
    }

    public final void pa(String[] strArr, z0.a aVar) {
        if (strArr == null || strArr.length == 0) {
            aVar.a(new String[0], false);
            return;
        }
        String[] strArr2 = new String[strArr.length];
        int i10 = 0;
        for (String str : strArr) {
            if (!g6.f.g(I(), str)) {
                strArr2[i10] = str;
                i10++;
            }
        }
        String[] strArr3 = (String[]) Arrays.copyOf(strArr2, i10);
        if (strArr3.length == 0) {
            aVar.a(strArr, true);
            return;
        }
        this.K1 = aVar;
        this.L1 = strArr;
        try {
            this.M1.a(strArr3);
        } catch (Exception e10) {
            pc.a.i(e10);
        }
    }

    public final void pb(String str) {
        EditText editText = (EditText) this.f2751o0.f2444m.findViewById(x7.p.f12956n);
        if (editText == null) {
            x0().q().c(x7.p.C, f8.w0.class, f8.d.f().g((this.W0 == 1 ? 48 : 80) | 8388613).j(B8()).i(this.V0 && P8()).e("text", str).a(), f8.w0.class.getSimpleName()).g(null).i();
            S8();
        } else {
            editText.setText(str);
            View findViewById = this.f2751o0.f2444m.findViewById(x7.p.f12948k0);
            if (findViewById != null) {
                findViewById.performClick();
            }
        }
    }

    @Override // e8.i0.a
    public void q(String str) {
        new z8.t2(this).p(str);
    }

    public final void q8() {
        w9.p g22 = this.f2749n0.g2();
        g22.V(true);
        this.f2749n0.g0(g22);
        w9.n.e().u(true);
        this.f2765v0.j();
        g6.n.q(I(), x7.u.L6);
        this.f2747m0.l1();
        this.f2769x0.setIncognitoModeEnabled(true ^ this.f2747m0.W1(G8()));
    }

    public final void q9() {
        r4.a n10;
        if (SystemClock.elapsedRealtime() - this.T1 < 300) {
            return;
        }
        this.T1 = SystemClock.elapsedRealtime();
        if (!g1() || R8()) {
            return;
        }
        r4.a d10 = d();
        if (d10 != null) {
            i6.i0 i0Var = i6.i0.f7006a;
            String url = d10.getUrl();
            if (i0Var.s(url)) {
                if (!this.f2747m0.e1(url)) {
                    g6.n.q(I(), x7.u.N1);
                    return;
                }
                if (r9.g.a().n(url)) {
                    g6.n.q(I(), x7.u.O1);
                    return;
                }
                int i10 = this.f2741g1;
                this.f2741g1 = d10.getId();
                i6.b bVar = i6.b.f6981a;
                bVar.g(H8(), this.f2740f1);
                db();
                if (i10 == d10.getId() || (n10 = this.L0.n(i10)) == null) {
                    return;
                }
                bVar.a(new i6.e(n10.p()));
                return;
            }
        }
        g6.n.q(I(), x7.u.M1);
    }

    public final void qa(final String str, final String[] strArr, final z0.a aVar) {
        if (strArr == null || strArr.length == 0) {
            aVar.a(new String[0], false);
            return;
        }
        final StringBuilder sb2 = new StringBuilder();
        for (String str2 : strArr) {
            if (sb2.length() > 0) {
                sb2.append("\n");
            }
            sb2.append(Y0(x7.u.f13341w7, p9(str2)));
        }
        j0().runOnUiThread(new Runnable() { // from class: c8.p0
            @Override // java.lang.Runnable
            public final void run() {
                w5.k.l(r0.I()).e0(r0.Y0(x7.u.Y7, g6.p.n(str, s6.this.X0(x7.u.Kg)))).J(sb2.toString()).w(x7.u.Ma, false).V(x7.u.f13101f, new k.m() { // from class: c8.g2
                    @Override // w5.k.m
                    public final void a(View view, k.p pVar) {
                        z0.a.this.a(r2, pVar.f12469b);
                    }
                }).P(x7.u.f13372z, new k.m() { // from class: c8.h2
                    @Override // w5.k.m
                    public final void a(View view, k.p pVar) {
                        z0.a.this.a(new String[0], pVar.f12469b);
                    }
                }).T(new DialogInterface.OnCancelListener() { // from class: c8.i2
                    @Override // android.content.DialogInterface.OnCancelListener
                    public final void onCancel(DialogInterface dialogInterface) {
                        z0.a.this.a(new String[0], false);
                    }
                }).f0();
            }
        });
    }

    public final void qb(int i10, int i11) {
        t4.b C8 = C8();
        if (C8 == null || C8.getWidth() <= 0 || C8.getHeight() <= 0) {
            return;
        }
        C8.getLocationOnScreen(new int[2]);
        s4.b.g(C8, za.a(y0(), (i10 - r1[0]) / C8.getWidth(), (i11 - r1[1]) / C8.getHeight()));
    }

    @Override // e8.n0.a
    public void r(t4.b bVar) {
        if (bVar == null && this.f2753p0.getChildCount() == 0) {
            return;
        }
        if (this.f2753p0.getChildCount() == 1 && this.f2753p0.getChildAt(0) == bVar) {
            return;
        }
        this.f2753p0.removeAllViews();
        if (bVar == null) {
            return;
        }
        bVar.setFocusable(true);
        this.f2753p0.addView(bVar);
    }

    @Override // androidx.fragment.app.Fragment
    public void r1(int i10, int i11, Intent intent) {
        Uri[] uriArr = null;
        if (i10 == 911) {
            if (intent == null || !intent.hasExtra("data")) {
                return;
            }
            final String stringExtra = intent.getStringExtra("data");
            w5.k.l(I()).d0(x7.u.f13324v3).J(stringExtra).u(false).V(R.string.ok, new k.m() { // from class: c8.g5
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.this.Da(stringExtra);
                }
            }).N(R.string.cancel, null).R(R.string.copy, new View.OnClickListener() { // from class: c8.h5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    g6.n.b(r0.I(), stringExtra, s6.this.R0().getString(x7.u.hg));
                }
            }).f0();
            return;
        }
        if (i10 == 111) {
            if (Build.VERSION.SDK_INT < 21) {
                if (this.E0 == null) {
                    return;
                }
                this.E0.onReceiveValue((intent == null || i11 != -1) ? null : intent.getData());
                this.E0 = null;
                return;
            }
            if (this.F0 == null) {
                return;
            }
            if (i11 == -1) {
                try {
                    ClipData clipData = intent.getClipData();
                    if (clipData != null) {
                        uriArr = new Uri[clipData.getItemCount()];
                        for (int i12 = 0; i12 < clipData.getItemCount(); i12++) {
                            uriArr[i12] = clipData.getItemAt(i12).getUri();
                        }
                    }
                } catch (Exception e10) {
                    pc.a.b(e10);
                }
            }
            if (uriArr == null || uriArr.length == 0) {
                uriArr = WebChromeClient.FileChooserParams.parseResult(i11, intent);
            }
            this.F0.onReceiveValue(uriArr);
        }
    }

    public final void r8() {
        i6.e H8 = H8();
        if (H8 == null) {
            return;
        }
        if (r9.g.a().c(H8.getUrl())) {
            g6.n.q(I(), x7.u.O1);
        } else {
            i6.c0.f6985a.j(H8, new q7.l() { // from class: c8.w4
                @Override // q7.l
                public final Object invoke(Object obj) {
                    return s6.G4(s6.this, (Integer) obj);
                }
            });
        }
    }

    public final void r9() {
        wb();
        int i10 = this.L0.i();
        if (i10 == 0) {
            return;
        }
        this.f2765v0.setTabSize(i10);
    }

    public final void ra() {
        w5.k.l(I()).d0(x7.u.If).I(x7.u.N7).V(x7.u.f13185l, new k.m() { // from class: c8.i4
            @Override // w5.k.m
            public final void a(View view, k.p pVar) {
                s6.G5(s6.this, view, pVar);
            }
        }).N(x7.u.J, null).f0();
    }

    public final void rb() {
        r4.a d10 = this.L0.d();
        if (R8() || d10 == null) {
            return;
        }
        if (d10.q()) {
            d10.s();
        } else {
            A(100);
        }
    }

    @Override // e8.k.a
    public void s(ValueCallback valueCallback) {
        this.E0 = valueCallback;
        Intent intent = new Intent("android.intent.action.GET_CONTENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        P2(Intent.createChooser(intent, X0(x7.u.Pf)), 111);
    }

    public final void s8() {
        this.f2747m0.N1();
        if (this.f2749n0.v().k() && this.f2749n0.g2().s() && (!u9.d.o(I(), G8()) || i() > 1)) {
            w5.k.l(I()).d0(x7.u.N4).I(x7.u.O4).w(x7.u.L3, false).V(x7.u.N4, new k.m() { // from class: c8.f5
                @Override // w5.k.m
                public final void a(View view, k.p pVar) {
                    s6.P3(s6.this, view, pVar);
                }
            }).N(R.string.cancel, null).f0();
        } else {
            j0().finish();
        }
    }

    public final void s9(i8.k kVar) {
        final WeakReference weakReference = new WeakReference(kVar);
        U7(new k8.o() { // from class: c8.o5
            @Override // k8.o
            public final void a(Object obj) {
                s6.g4(weakReference, (Integer) obj);
            }
        });
    }

    public final void sa(String str, int i10) {
        if (str == null || str.isEmpty()) {
            return;
        }
        i6.i0 i0Var = i6.i0.f7006a;
        if (i0Var.k(str)) {
            h8(null, str, i10);
            return;
        }
        if (i0Var.l(str)) {
            L8(str, new File(Uri.parse(str).getPath()), i10);
            return;
        }
        String str2 = (String) this.S0.get(str);
        if (str2 != null && !str2.isEmpty()) {
            File file = new File(str2);
            if (file.isFile() && file.lastModified() >= System.currentTimeMillis() - 86400000) {
                L8(str, file, i10);
                return;
            }
        }
        t4.b C8 = C8();
        if (C8 == null) {
            return;
        }
        if (this.f2747m0.e1(C8.getUrl())) {
            this.R0.a(str, i10);
            s4.b.g(C8, "javascript:(function(){var a=new XMLHttpRequest;a.open(\"GET\",\"__URL__\",!0);a.responseType=\"blob\";a.onload=function(){if(200===a.status){var b=new FileReader;b.onloadend=function(){window.via.download(\"__SECRET__\",\"__URL__\",b.result)};b.readAsDataURL(a.response)}else window.via.download(\"__SECRET__\",\"__URL__\",\"\")};a.onerror=function(){window.via.download(\"__SECRET__\",\"__URL__\",\"\")};a.send()})();".replace("__URL__", str).replace("__SECRET__", this.f2740f1));
        } else {
            h8(str, null, i10);
        }
        g6.n.q(I(), x7.u.Ch);
    }

    public final void sb(boolean z10) {
        String str;
        w9.n.e().p(true);
        j0().setTheme(z10 ? x7.v.f13385a : x7.v.f13386b);
        R8();
        this.U0 = g6.y.H(this.U0);
        if (u9.d.m(I(), G8())) {
            yb(0, false);
        } else {
            yb(g6.e.a(I(), x7.k.f12787b), false);
        }
        Eb(this.W0);
        int i10 = g6.y.C(this.f2749n0.c0()) ? 128 : 64;
        if (!z10) {
            i10 = 0;
        }
        this.f2751o0.setWindowFilterColor(Color.argb(Math.max(i10, (int) ((this.f2749n0.E2().b() / 100.0f) * 255.0f)), 0, 0, 0));
        this.f2747m0.w1();
        this.f2747m0.n1(false, true);
        j8.q qVar = this.G1;
        if (qVar != null && (str = this.f2743i1) != null) {
            ib(qVar.f(str), true);
        }
        if (this.C0 != null) {
            Qa(false);
            Qa(true);
        }
        this.f2751o0.setNightModeEnabled(z10);
        if (this.f2749n0.Z()) {
            return;
        }
        FrameLayout frameLayout = this.f2753p0;
        frameLayout.dispatchConfigurationChanged(frameLayout.getResources().getConfiguration());
    }

    @Override // e8.n0.a
    public void t(String str, String str2, SslCertificate sslCertificate) {
        if (str2 != null) {
            int length = str2.length();
            str2 = z8.w2.f(str2);
            if (length != str2.length()) {
                str = z8.b0.E(str2);
            }
        }
        if (u9.d.m(I(), str2)) {
            this.f2769x0.setTitle(str);
        } else {
            if (this.f2749n0.d1() != 0 || this.f2736b1) {
                return;
            }
            if (TextUtils.isEmpty(str)) {
                str = X0(x7.u.Qg);
            }
            this.f2769x0.setTitle(z8.b0.G(str, str2));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void t1(Context context) {
        super.t1(context);
        j0().h().h(this, this.f2752o1);
        x0().l(new androidx.fragment.app.h0() { // from class: c8.h4
            @Override // androidx.fragment.app.h0
            public final void k(FragmentManager fragmentManager, Fragment fragment) {
                s6.g3(s6.this, fragmentManager, fragment);
            }
        });
        I().registerComponentCallbacks(this);
    }

    public final void t8(v9.f fVar) {
        t4.b C8 = C8();
        if (C8 == null) {
            return;
        }
        this.f2770x1.a(X0(x7.u.f13313u5), X0(x7.u.Og), new c(I(), fVar, new WeakReference(C8)));
    }

    public final void t9(mark.via.download.m mVar) {
        mVar.q3(new m.a() { // from class: c8.b5
            @Override // mark.via.download.m.a
            public final void a(mark.via.download.e eVar) {
                s6.this.e8(eVar);
            }
        });
    }

    public final void ta() {
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(R0().getDimensionPixelSize(x7.n.f12820h), R0().getDimensionPixelSize(x7.n.f12820h));
        int dimensionPixelSize = R0().getDimensionPixelSize(x7.n.f12819g);
        int S = this.f2749n0.S();
        if ((S & 3) == 3) {
            layoutParams.addRule(9, -1);
        } else {
            if ((S & 5) != 5) {
                layoutParams.addRule(14, -1);
                layoutParams.addRule(12, -1);
                layoutParams.topMargin = dimensionPixelSize;
                layoutParams.bottomMargin = dimensionPixelSize;
                layoutParams.leftMargin = dimensionPixelSize;
                layoutParams.rightMargin = dimensionPixelSize;
                this.f2761t0.setLayoutParams(layoutParams);
            }
            layoutParams.addRule(11, -1);
        }
        if ((S & 80) != 80) {
            layoutParams.addRule(15, -1);
            layoutParams.topMargin = dimensionPixelSize;
            layoutParams.bottomMargin = dimensionPixelSize;
            layoutParams.leftMargin = dimensionPixelSize;
            layoutParams.rightMargin = dimensionPixelSize;
            this.f2761t0.setLayoutParams(layoutParams);
        }
        layoutParams.addRule(12, -1);
        layoutParams.topMargin = dimensionPixelSize;
        layoutParams.bottomMargin = dimensionPixelSize;
        layoutParams.leftMargin = dimensionPixelSize;
        layoutParams.rightMargin = dimensionPixelSize;
        this.f2761t0.setLayoutParams(layoutParams);
    }

    public final void tb() {
        boolean d10 = this.f2749n0.d();
        pc.a.a("current night mode: %s", Boolean.valueOf(d10));
        if (!o1()) {
            sb(d10);
            return;
        }
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this.f2773z0, "alpha", 0.2f, 1.0f);
        ofFloat.setDuration(300L);
        ofFloat.setInterpolator(new AccelerateInterpolator());
        sb(d10);
        ofFloat.start();
    }

    @Override // c8.wa
    public boolean u(String str) {
        Object obj;
        if (str != null && str.length() >= 6 && "via://".equalsIgnoreCase(str.substring(0, 6))) {
            str = "v://" + str.substring(6);
        }
        if (z8.w2.t(str)) {
            String substring = str.substring(9);
            int d10 = u9.d.d(I(), G8());
            if (d10 == 2 || d10 == 11) {
                this.f2747m0.s1(substring.isEmpty() ? 2 : 11, substring);
            } else {
                N9(Uri.decode(substring));
            }
            return true;
        }
        if (z8.w2.u(str)) {
            this.f2747m0.s1(3, null);
            return true;
        }
        if (!z8.w2.z(str)) {
            if (str.startsWith("thunder://") || str.startsWith("qqdl://") || str.startsWith("flashget://")) {
                String D = z8.b0.D(str);
                if (!TextUtils.isEmpty(D)) {
                    Xa(new e.b().j(D).k(this.f2749n0.H1()).c("attachment").d(-1L).b());
                }
                return true;
            }
            if (str.startsWith("baidubox://") || str.startsWith("baiduboxapp://") || str.startsWith("baiduboxlite://")) {
                return true;
            }
            if (Build.VERSION.SDK_INT < 21 || !str.startsWith("file://") || !"pdf".equals(i6.i0.f7006a.c(str))) {
                return J9(str);
            }
            g6.i.h(this, za.g.class, v5.a.b().e("pdfPath", str).a());
            return true;
        }
        if (z8.w2.o(str)) {
            final String b10 = z8.w2.b(str);
            i6.i0 i0Var = i6.i0.f7006a;
            if (i0Var.s(b10)) {
                this.f2747m0.n0(i0Var.f(b10));
                this.f2773z0.post(new Runnable() { // from class: c8.c5
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.m9(b10);
                    }
                });
            }
            return true;
        }
        if (z8.w2.r(str)) {
            final String f10 = z8.w2.f(str);
            if (!TextUtils.isEmpty(f10) && !i6.i0.f7006a.p(f10)) {
                this.f2773z0.post(new Runnable() { // from class: c8.d5
                    @Override // java.lang.Runnable
                    public final void run() {
                        s6.this.m9(f10);
                    }
                });
            }
            return true;
        }
        if (z8.w2.w(str)) {
            U9();
            return true;
        }
        if (z8.w2.y(str)) {
            g6.i.g(this, lb.k.class);
            return true;
        }
        if (z8.w2.x(str)) {
            String k10 = z8.w2.k(str);
            if (k10 == null || k10.isEmpty()) {
                ba();
            } else {
                Fa(k10, true);
            }
            return true;
        }
        if (z8.w2.s(str)) {
            if (u9.d.d(I(), G8()) == 5) {
                this.f2747m0.s1(3, null);
            } else {
                T9();
            }
            return true;
        }
        if (z8.w2.q(str)) {
            Q9();
            return true;
        }
        if (z8.w2.v(str)) {
            V9();
            return true;
        }
        if (z8.w2.p(str)) {
            w.d h10 = z8.w2.h(str);
            int d11 = u9.d.d(I(), G8());
            if (d11 == 2 || d11 == 11 || d11 == 5) {
                this.f2747m0.s1(g6.p.f((String) h10.f12338a) ? 2 : 11, (String) h10.f12338a);
            } else if (d11 == 1) {
                L9((String) h10.f12338a, (String) h10.f12339b);
            } else {
                O9((String) h10.f12338a);
            }
            return true;
        }
        if (z8.w2.B(str)) {
            pb(z8.w2.m(str));
            return true;
        }
        if (!z8.w2.A(str)) {
            int intValue = ((Integer) z8.b0.Q(str).f12338a).intValue();
            if (intValue != 1) {
                this.f2747m0.s1(intValue, null);
            } else {
                this.f2747m0.V0();
            }
            return true;
        }
        w.d j10 = z8.w2.j(str);
        if (j10 != null && (obj = j10.f12338a) != null && ((String[]) obj).length > 0) {
            this.f2747m0.F1((String[]) obj, (String) j10.f12339b);
        }
        return true;
    }

    public final void u8(boolean z10) {
        t4.b C8 = C8();
        if (C8 == null) {
            return;
        }
        C8.findNext(z10);
    }

    public final void u9(qa.e1 e1Var) {
        this.f2751o0.setBlurEnabled(true);
        this.f2751o0.setDescendantFocusability(393216);
        this.f2751o0.clearFocus();
        e1Var.i0().a(new androidx.lifecycle.f() { // from class: c8.v4
            @Override // androidx.lifecycle.f
            public final void a(androidx.lifecycle.h hVar, Lifecycle.Event event) {
                s6.S3(s6.this, hVar, event);
            }
        });
    }

    public final void ua() {
        if (Build.VERSION.SDK_INT >= 21 && this.f2760s1 == this.U0) {
            z8.l3.k(I(), this.f2762t1);
        }
    }

    public final void ub() {
        int i10 = (this.f2750n1 || !(this.f2745k1 || this.f2749n0.K1() || this.f2749n0.l2() > 0)) ? 0 : 1;
        if (this.X0 == i10) {
            return;
        }
        if (i10 != 0) {
            boolean z10 = this.f2749n0.v0() == 2;
            this.f2753p0.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
            if (this.f2771y0.getVisibility() == 0) {
                this.f2753p0.setTranslationY(z10 ? 0.0f : this.f2771y0.getHeight());
            }
        } else {
            this.f2771y0.setVisibility(0);
            this.f2767w0.setVisibility(0);
            this.f2753p0.setTranslationY(0.0f);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(3, this.f2771y0.getId());
            layoutParams.addRule(2, this.f2767w0.getId());
            this.f2753p0.setLayoutParams(layoutParams);
        }
        this.X0 = i10;
    }

    public final void v8(String str) {
        t4.b C8 = C8();
        if (C8 == null) {
            return;
        }
        if (str == null) {
            str = "";
        }
        if (str.isEmpty()) {
            C8.setFindListener(null);
            La(-1, 0, true);
        } else {
            C8.setFindListener(new WebView.FindListener() { // from class: c8.q6
                @Override // android.webkit.WebView.FindListener
                public final void onFindResultReceived(int i10, int i11, boolean z10) {
                    s6.this.La(i10, i11, z10);
                }
            });
        }
        C8.findAllAsync(str);
    }

    public final void v9(f8.h hVar) {
        hVar.e3(new j());
    }

    public boolean va(WebView webView, int i10) {
        String url;
        if (webView != null && webView.getSettings().getJavaScriptEnabled() && (url = webView.getUrl()) != null && !url.isEmpty()) {
            i6.i0 i0Var = i6.i0.f7006a;
            if (!i0Var.l(url)) {
                String f10 = i0Var.f(url);
                if (!TextUtils.isEmpty(f10)) {
                    if (i10 == 4) {
                        i6.b.f6981a.d(new i6.e(webView), this.f2740f1);
                        S7();
                        return !this.f2749n0.g2().D() || !this.f2749n0.g2().D() || r9.g.a().e(url) || this.Q0.b(webView, url, 4);
                    }
                    if (i10 == 1) {
                        StringBuilder sb2 = new StringBuilder();
                        if (this.f2747m0.b1(url) && i0Var.s(url)) {
                            sb2.append(m8.b.b(f10));
                            s4.b.g(webView, this.f2747m0.I0(f10));
                        }
                        if (!"music.163.com".equals(f10) && !"taobao.com".equals(f10) && this.f2747m0.d1(url)) {
                            sb2.append(rc.a(y0(), 1280));
                        } else if (this.f2749n0.g2().n()) {
                            sb2.append(rc.b(y0()));
                        }
                        int J0 = this.f2747m0.J0(url);
                        if (J0 == 2) {
                            sb2.append(ya.b(y0()));
                        } else if (J0 != 3) {
                            sb2.append(ya.c(y0()));
                        } else {
                            sb2.append(ya.a(y0()));
                        }
                        if (this.f2749n0.x1() && this.f2749n0.d()) {
                            sb2.append("(function(){if(!document.getElementById('via_inject_css_night')){var css=document.createElement('style');css.id='via_inject_css_night';css.type='text/css';css.rel=\"stylesheet\";var textNode=document.createTextNode('html{background-color:#000!important}*{color:#999!important;box-shadow:none!important;background-color:transparent!important;border-color:#444!important;border-top-color:#444!important;border-bottom-color:#444!important;border-left-color:#444!important;border-right-color:#444!important}body{background-color:transparent!important}:after,:before{background-color:transparent!important;border-color:#444!important}a,a *{color:#409B9B!important;text-decoration:none!important}.link:hover,.link:hover *,[role=button]:hover *,[role=link]:hover,[role=link]:hover *,[role=menuitem]:hover,[role=menuitem]:hover *,a:hover,a:hover *,a:visited:hover,a:visited:hover *,div[onclick]:hover,span[onclick]:hover{color:#F0F0F0!important}a:visited,a:visited *{color:#607069!important}.selected,.selected *,[href=\"#\"],a.active,a.active *,a.highlight,a.highlight *{color:#DDD!important;font-weight:700!important}[class*=header],[class*=header] td,[class*=headline],[id*=header],[id*=headline],h1,h1 *,h2,h2 *,h3,h3 *,h4,h5,h6,strong{color:#DDD!important}[class*=alert],[class*=error],code,div[onclick],span[onclick]{color:#900!important}::-moz-selection{background-color:#377!important;color:#000!important}::selection{background-color:#377!important;color:#000!important}:focus{outline:0!important}div[role=navigation],div[style=\"display: block;\"]{background-color:rgba(0,0,0,.5)!important}table{background-color:rgba(40,30,30,.6)!important;border-radius:6px!important}table>tbody>tr:nth-child(even),table>tbody>tr>td:nth-child(even){background-color:rgba(0,0,0,.2)!important}#ghostery-purple-bubble,#translator-popup,.hovercard,.menu,.tooltip,.vbmenu_popup,[class*=dropdown],[class*=nav] ul,[class*=popup],[class=title],[id*=Menu],[id*=menu],[id*=nav] ul,a[id*=ghosteryfirefox],a[onclick][style*=display],div[role=dialog],div[role=menu],div[style*=\"position:\"][style*=\"left:\"][style*=visible],div[style*=\"z-index:\"][style*=\"left:\"][style*=visible],div[style*=\"-moz-user-select\"],embed,iframe,label [onclick],nav,nav ul,span[class*=script] div,ul[class*=menu],ul[style*=\"display:\"],ul[style*=\"visibility:\"] ul{background-color:rgba(5,5,5,.9)!important;border-radius:5px;box-shadow:1px 1px 5px #000!important}#footer,#header,footer,header{background-color:rgba(19,19,19,.9)!important;box-shadow:0 0 5px #000!important}body>#dialog,body>.xenOverlay{background-color:rgba(19,19,19,.96)!important;background-clip:padding-box!important;box-shadow:0 0 15px #000,inset 0 0 0 1px rgba(200,200,200,.5),inset 0 0 5px #111!important}[id*=lightbox],[id*=overlay],blockquote{background-color:rgba(35,35,35,.9)!important;border-radius:5px}.Message code,dl,pre{background-color:rgba(5,5,5,.5)!important}.install[onclick],[role=button],a.BigButton,a.TabLink,a.button,a.submit,button,input,select{-moz-appearance:none!important;-webkit-appearance:none!important;transition:border-color .3s!important;background-color:#060606!important;color:#BBB!important;box-shadow:0 0 2px rgba(0,0,0,.9)!important}a[class*=button]:not(:empty),a[href=\"javascript:;\"],a[id*=Button]:not(:empty),a[id*=button]:not(:empty),div[class*=button][onclick]{transition:border-color .3s!important;background-color:#060606!important;color:#BBB!important;border-color:#333!important;box-shadow:0 0 2px rgba(0,0,0,.9)!important}a[class*=button]:not(:empty):hover,a[href=\"javascript:;\"]:hover,a[id*=Button]:not(:empty):hover,a[id*=button]:hover,div[class*=button][onclick]:hover{background-color:#151515!important;color:#FFF!important}a.button *,a.submit *,button *,input *,select *{color:#BBB!important}[role=button]:hover,a.BigButton:hover,a.TabLink:hover,a.button:hover,a.submit:hover,button:hover,input:hover,input[type=button]:hover,select:hover{border-top-color:#555!important;border-bottom-color:#555!important;border-left-color:#555!important;border-right-color:#555!important}input:focus,select:focus{box-shadow:0 0 5px #077!important}input :hover *{color:#F0F0F0!important}button[disabled],button[disabled]:focus,button[disabled]:hover,input[disabled],input[disabled]:focus,input[disabled]:hover,select[disabled],select[disabled]:focus,select[disabled]:hover{opacity:.5!important;border-color:#333!important}input[type=checkbox]{border-radius:1px!important}input[type=radio],input[type=radio]:focus{border-radius:100%!important}input[type=checkbox],input[type=radio]{min-width:12px;min-height:12px}input[type=checkbox]:checked,input[type=radio]:checked{border-color:#077!important;box-shadow:0 0 5px #077!important}select{padding-right:15px!important;background-color:#060606!important;transition:border-color .3s,background-position .3s!important}.Active .TabLink,a.BigButton:active,a.TabLink:active,a.button:active,a.submit:active,a[class*=button]:not(:empty):active,button:active,input[type=button]:active,input[type=submit]:active{background-color:#292929!important;color:#FFF!important}textarea{-moz-appearance:none!important;-webkit-appearance:none!important;background-color:rgba(0,0,0,.3)!important;border-radius:3px!important;box-shadow:inset 0 0 8px #000!important;transition:border-color,background,.3s!important}textarea,textarea *{color:#C8C8C8!important}textarea:focus:hover,textarea:hover{border-color:#333!important}textarea:focus{background-color:rgba(0,0,0,.5)!important;border-color:#222!important}textarea:focus,textarea:focus>*{box-shadow:none!important}optgroup,option{-moz-appearance:none!important;-webkit-appearance:none!important;background-color:0 0!important;color:#666!important}optgroup{background-color:#222!important;color:#DDD!important}option:checked,option:focus,option:not([disabled]):hover{background-color:linear-gradient(#333,#292929)!important;color:#DDD!important}img{opacity:.7!important;transition:opacity .2s}#mpiv-popup,a:hover img,img:hover{opacity:1!important}.read-whole-mask .exp-mask,.se-head-tabcover,.wgt-exp-content .exp-img-mask{background-image:none!important}.s_card{background:0 0!important}');css.appendChild(textNode);var o=document.getElementsByTagName(\"head\");if(o.length>0&&o[0].appendChild(css)){}};})();");
                            final WeakReference weakReference = new WeakReference(webView);
                            webView.postDelayed(new Runnable() { // from class: c8.m5
                                @Override // java.lang.Runnable
                                public final void run() {
                                    s6.u4(weakReference);
                                }
                            }, 300L);
                        }
                        sb2.append(za.b(y0(), this.f2740f1));
                        sb2.append(c8.a.b(y0()));
                        sb2.append("(function(){var n=\"via-fake-print\";if(!window[n])try{window[n]=!0;var i=window.print;\"function\"==typeof i&&/\\{\\s*\\[native code\\]\\s*\\}/.test(Function.prototype.toString.call(i))&&(window.print=function(){window.via.cmd(516)})}catch(n){}})();");
                        sb2.append("(function(){if(!window[\"via-fake-notification\"])try{window[\"via-fake-notification\"]=!0,window.Notification=function(a,b){},window.Notification.permission=\"denied\",window.Notification.requestPermission=function(a){\"function\"===typeof a&&a(\"denied\");return Promise.resolve(\"denied\")}}catch(a){}})();");
                        if (!this.f2749n0.g2().E()) {
                            sb2.append("(function(){if(!window[\"via-fake-vibrate\"])try{window[\"via-fake-vibrate\"]=!0;var b=function(a){return!0}.bind(window);window.navigator.vibrate=b}catch(a){}})();");
                        }
                        int i11 = Build.VERSION.SDK_INT;
                        if (i11 >= 21 && i11 < 28) {
                            sb2.append(i6.q.f7045a.a());
                        }
                        sb2.append(mb.b(I(), this.f2740f1));
                        String Y0 = this.f2749n0.Y0();
                        if (Y0 != null && !Y0.isEmpty()) {
                            sb2.append(ab.a(I(), "/" + Y0));
                        }
                        if (sb2.length() > 0) {
                            s4.b.g(webView, sb2.toString());
                        }
                        return !this.f2749n0.g2().D() || r9.g.a().e(url) || this.Q0.b(webView, url, 1);
                    }
                    char c10 = (this.f2749n0.g2().D() && !r9.g.a().e(url) && this.Q0.b(webView, url, 2)) ? (char) 1 : (char) 0;
                    i6.c0.f6985a.q(new i6.e(webView), new q7.l() { // from class: c8.n5
                        @Override // q7.l
                        public final Object invoke(Object obj) {
                            return s6.i4(s6.this, (Boolean) obj);
                        }
                    });
                    if (c10 > 0) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final void vb() {
        if (C8() != null) {
            U7(new k8.o() { // from class: c8.x3
                @Override // k8.o
                public final void a(Object obj) {
                    s6.Q5(s6.this, (Integer) obj);
                }
            });
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void w1(Bundle bundle) {
        super.w1(bundle);
        pa.r.b(I()).h().a(this).a(this);
        boolean z10 = false;
        if (w0() != null && w0().getBoolean("CUSTOM_TAB", false)) {
            z10 = true;
        }
        this.f2750n1 = z10;
        x0().m(new FragmentManager.m() { // from class: c8.f4
            @Override // androidx.fragment.app.FragmentManager.m
            public /* synthetic */ void a(androidx.activity.b bVar) {
                androidx.fragment.app.e0.c(this, bVar);
            }

            @Override // androidx.fragment.app.FragmentManager.m
            public /* synthetic */ void b(Fragment fragment, boolean z11) {
                androidx.fragment.app.e0.b(this, fragment, z11);
            }

            @Override // androidx.fragment.app.FragmentManager.m
            public /* synthetic */ void c(Fragment fragment, boolean z11) {
                androidx.fragment.app.e0.d(this, fragment, z11);
            }

            @Override // androidx.fragment.app.FragmentManager.m
            public /* synthetic */ void d() {
                androidx.fragment.app.e0.a(this);
            }

            @Override // androidx.fragment.app.FragmentManager.m
            public final void onBackStackChanged() {
                s6.this.wb();
            }
        });
    }

    public void w9() {
        if (!k9()) {
            L0().e1();
            return;
        }
        if (R8()) {
            return;
        }
        if (this.f2759s0 != null || this.f2757r0 != null) {
            T();
            return;
        }
        if (this.f2745k1) {
            if (SystemClock.elapsedRealtime() - this.T0 > 1500) {
                g6.n.q(I(), x7.u.M5);
                this.T0 = SystemClock.elapsedRealtime();
                return;
            } else {
                this.T0 = 0L;
                Na(false);
                return;
            }
        }
        if (this.f2750n1) {
            r4.a d10 = this.L0.d();
            if (d10 != null && d10.j()) {
                d10.g();
                return;
            } else if (i() > 1) {
                this.f2747m0.B0();
                return;
            } else {
                j0().finish();
                return;
            }
        }
        if (!u9.d.o(I(), G8())) {
            I8();
            return;
        }
        if (this.L0.i() > 1) {
            this.f2747m0.B0();
        } else if (SystemClock.elapsedRealtime() - this.T0 <= 1500) {
            s8();
        } else {
            g6.n.s(I(), R0().getString(x7.u.T7));
            this.T0 = SystemClock.elapsedRealtime();
        }
    }

    public final void wa(String str, String str2, String str3) {
        if (g6.p.f(str)) {
            return;
        }
        if (g6.p.f(str2) && g6.p.f(str3)) {
            return;
        }
        this.f2772y1.put(str, okhttp3.l.a(str2, str3));
    }

    public final void wb() {
        xb(G8());
    }

    public final void x8(View view, x.k0 k0Var, boolean z10) {
        if (!z8.l3.f13851a || k0Var == null || view == null) {
            return;
        }
        if (!z10) {
            view.setPadding(0, 0, 0, 0);
            return;
        }
        r.f g10 = k0Var.g(k0.m.f() | k0.m.b() | k0.m.a());
        view.setPadding(g10.f10596a, g10.f10597b, g10.f10598c, g10.f10599d);
    }

    public final boolean x9() {
        if (!this.f2749n0.r2()) {
            return false;
        }
        fa(18);
        return true;
    }

    public final void xa(String str) {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 29 || i10 < 23 || g6.f.g(I(), "android.permission.WRITE_EXTERNAL_STORAGE")) {
            sa(str, 4);
            return;
        }
        this.O1 = str;
        try {
            this.Q1.a("android.permission.WRITE_EXTERNAL_STORAGE");
        } catch (Exception e10) {
            pc.a.i(e10);
        }
    }

    public final void xb(String str) {
        this.f2752o1.j(!(z8.n3.g(I()) && Ta(str)));
    }

    @Override // e8.i.a
    public d8.e y() {
        if (this.K0 == null) {
            this.K0 = new u(this, null);
        }
        return this.K0;
    }

    public final void y8(int i10, int i11) {
        String c10;
        t4.b C8 = C8();
        if (C8 == null || (c10 = za.c(y0())) == null) {
            return;
        }
        int[] iArr = new int[2];
        C8.getLocationOnScreen(iArr);
        int i12 = i10 - iArr[0];
        int i13 = i11 - iArr[1];
        s4.b.g(C8, c10.replace("__X__", String.valueOf(i12)).replace("__Y__", String.valueOf(i13)).replace("__WW__", String.valueOf(C8.getWidth())).replace("__WH__", String.valueOf(C8.getHeight())));
        this.N0.setIsLongpressEnabled(false);
        g6.y.Y(C8, i12, i13);
        C8.postDelayed(new Runnable() { // from class: c8.d3
            @Override // java.lang.Runnable
            public final void run() {
                s6.this.N0.setIsLongpressEnabled(true);
            }
        }, 1000L);
    }

    public final boolean y9() {
        if (!this.f2749n0.r2()) {
            return false;
        }
        fa(17);
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:44:0x0128 A[ADDED_TO_REGION] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final w.d ya(File file, String str) {
        OutputStream outputStream;
        InputStream inputStream;
        Uri uri;
        Uri fromFile;
        InputStream inputStream2 = null;
        if (file == null || !file.isFile()) {
            return null;
        }
        String r10 = z8.c1.r(file.getPath());
        String c10 = l5.c.c(r10, "image/*");
        String b10 = l5.b.b(str, null, c10);
        int lastIndexOf = b10.lastIndexOf(46);
        if (r10 != null && lastIndexOf > 0 && lastIndexOf > (b10.length() - r10.length()) - 3) {
            int i10 = lastIndexOf + 1;
            if (!r10.equals(b10.substring(i10))) {
                b10 = b10.substring(0, i10) + r10;
            }
        }
        try {
            try {
                if (Build.VERSION.SDK_INT >= 29) {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("_display_name", b10);
                    contentValues.put("mime_type", c10);
                    contentValues.put("relative_path", Environment.DIRECTORY_PICTURES + "/Via");
                    fromFile = I().getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues);
                    if (fromFile == null) {
                        g6.j.a(null);
                        g6.j.a(null);
                        return null;
                    }
                    try {
                        outputStream = I().getContentResolver().openOutputStream(fromFile);
                    } catch (Exception e10) {
                        e = e10;
                        uri = fromFile;
                        inputStream = null;
                        outputStream = null;
                        try {
                            pc.a.i(e);
                            if (Build.VERSION.SDK_INT >= 29) {
                                z8.b1.e(I(), uri);
                            }
                            g6.j.a(inputStream);
                            g6.j.a(outputStream);
                            return null;
                        } catch (Throwable th) {
                            th = th;
                            inputStream2 = inputStream;
                            g6.j.a(inputStream2);
                            g6.j.a(outputStream);
                            throw th;
                        }
                    }
                } else {
                    File file2 = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), "Via");
                    File file3 = new File(file2, z8.c1.K(file2.getAbsolutePath(), b10));
                    outputStream = new FileOutputStream(file3);
                    try {
                        try {
                            fromFile = Uri.fromFile(file3);
                        } catch (Exception e11) {
                            e = e11;
                            inputStream = null;
                            uri = null;
                            pc.a.i(e);
                            if (Build.VERSION.SDK_INT >= 29 && uri != null) {
                                z8.b1.e(I(), uri);
                            }
                            g6.j.a(inputStream);
                            g6.j.a(outputStream);
                            return null;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        g6.j.a(inputStream2);
                        g6.j.a(outputStream);
                        throw th;
                    }
                }
                if (outputStream == null) {
                    g6.j.a(null);
                    g6.j.a(outputStream);
                    return null;
                }
                try {
                    InputStream i11 = z8.b1.i(I(), Uri.fromFile(file));
                    if (i11 == null) {
                        g6.j.a(i11);
                        g6.j.a(outputStream);
                        return null;
                    }
                    try {
                        z8.x2.a(i11, outputStream);
                        outputStream.flush();
                        mark.via.download.i1.f(I(), fromFile);
                        w.d a10 = w.d.a(fromFile, c10);
                        g6.j.a(i11);
                        g6.j.a(outputStream);
                        return a10;
                    } catch (Exception e12) {
                        Uri uri2 = fromFile;
                        inputStream = i11;
                        e = e12;
                        uri = uri2;
                        pc.a.i(e);
                        if (Build.VERSION.SDK_INT >= 29) {
                        }
                        g6.j.a(inputStream);
                        g6.j.a(outputStream);
                        return null;
                    } catch (Throwable th3) {
                        inputStream2 = i11;
                        th = th3;
                        g6.j.a(inputStream2);
                        g6.j.a(outputStream);
                        throw th;
                    }
                } catch (Exception e13) {
                    e = e13;
                    uri = fromFile;
                    inputStream = null;
                }
            } catch (Exception e14) {
                e = e14;
                inputStream = null;
                uri = null;
                outputStream = null;
            }
        } catch (Throwable th4) {
            th = th4;
            outputStream = null;
        }
    }

    public final void yb(int i10, boolean z10) {
        if (this.U0 == 0) {
            z10 = false;
        }
        if (i10 != 0) {
            if (!this.f2749n0.s2() || this.f2749n0.d()) {
                i10 = g6.e.a(I(), x7.k.f12787b);
            }
            if (i10 != this.U0 || this.V0) {
                Q7(i10, z10, false);
                return;
            }
            return;
        }
        if (!P8()) {
            i10 = this.f2749n0.c0();
            if (i10 == -1) {
                i10 = g6.e.a(I(), x7.k.f12787b);
            } else if (this.f2749n0.d()) {
                i10 = g6.y.G(-16777216, i10, 0.5f);
            }
        }
        if (i10 == this.U0 && this.V0) {
            return;
        }
        Q7(i10, z10, true);
    }

    @Override // e8.l.a
    public void z(View view, int i10, WebChromeClient.CustomViewCallback customViewCallback) {
        pc.a.a("on show custom view", new Object[0]);
        if (view == null) {
            return;
        }
        if (this.f2757r0 != null && this.G0 != null) {
            try {
                customViewCallback.onCustomViewHidden();
                return;
            } catch (Exception unused) {
                return;
            }
        }
        this.H0 = SystemClock.elapsedRealtime();
        if (this.I0 > 1) {
            this.f2749n0.m(0);
        }
        this.J1 = j0().getRequestedOrientation();
        view.setKeepScreenOn(true);
        this.f2757r0 = view;
        pc.a.a("custom view: %s", view);
        this.G0 = customViewCallback;
        FrameLayout frameLayout = (FrameLayout) j0().getWindow().getDecorView();
        this.f2759s0 = (com.tuyafeng.support.widget.v) new h6.a(new com.tuyafeng.support.widget.v(I()), new FrameLayout.LayoutParams(-1, -1)).f(-16777216).l();
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        frameLayout.addView(this.f2759s0, layoutParams);
        this.f2759s0.addView(this.f2757r0, 0, layoutParams);
        this.f2759s0.setTitle(E8());
        this.f2759s0.postDelayed(new Runnable() { // from class: c8.x4
            @Override // java.lang.Runnable
            public final void run() {
                s6.Z4(s6.this);
            }
        }, 150L);
        this.f2753p0.setVisibility(4);
        Ma(true);
        T8(false);
        wb();
    }

    public final String z8(String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        return (String) this.f2772y1.get(str);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public boolean z9(int i10, KeyEvent keyEvent) {
        if (i10 != 3) {
            if (i10 != 30) {
                if (i10 != 40) {
                    if (i10 != 46) {
                        if (i10 != 51) {
                            if (i10 != 61) {
                                if (i10 != 82) {
                                    if (i10 == 84) {
                                        fa(4);
                                        return true;
                                    }
                                    if (i10 == 111) {
                                        R8();
                                        return true;
                                    }
                                    if (i10 == 135) {
                                        fa(1);
                                        return true;
                                    }
                                    if (i10 == 21 || i10 == 22) {
                                        if (keyEvent.isAltPressed()) {
                                            fa(i10 == 21 ? 12 : 13);
                                            return true;
                                        }
                                    } else {
                                        if (i10 == 24) {
                                            return this.f2759s0 == null && this.f2757r0 == null && !this.f2745k1 && !O8() && y9();
                                        }
                                        if (i10 == 25) {
                                            return this.f2759s0 == null && this.f2757r0 == null && !this.f2745k1 && !O8() && x9();
                                        }
                                        if (i10 != 48) {
                                            if (i10 != 49) {
                                                if (i10 == 92 || i10 == 93) {
                                                    z8.b0.V(C8(), i10 == 92 ? 2 : 3);
                                                    return true;
                                                }
                                                switch (i10) {
                                                    case 8:
                                                    case 9:
                                                    case 10:
                                                    case 11:
                                                    case 12:
                                                    case 13:
                                                    case 14:
                                                    case 15:
                                                    case 16:
                                                        if (keyEvent.isCtrlPressed()) {
                                                            this.f2747m0.X1(i10 == 16 ? this.L0.i() - 1 : i10 - 8);
                                                            break;
                                                        }
                                                        break;
                                                    default:
                                                        switch (i10) {
                                                            case 32:
                                                                if (keyEvent.isCtrlPressed()) {
                                                                    fa(6);
                                                                    break;
                                                                }
                                                                break;
                                                            case 34:
                                                                if (!keyEvent.isCtrlPressed()) {
                                                                    if (keyEvent.isAltPressed()) {
                                                                        eb();
                                                                        break;
                                                                    }
                                                                } else {
                                                                    fa(14);
                                                                    break;
                                                                }
                                                                break;
                                                            case 35:
                                                                if (keyEvent.isCtrlPressed()) {
                                                                    fa(keyEvent.isShiftPressed() ? 22 : 21);
                                                                    break;
                                                                }
                                                                break;
                                                            case 36:
                                                                if (keyEvent.isCtrlPressed()) {
                                                                    fa(8);
                                                                    break;
                                                                }
                                                                break;
                                                        }
                                                }
                                                return true;
                                            }
                                            if (keyEvent.isCtrlPressed()) {
                                                fa(20);
                                                return true;
                                            }
                                        } else if (keyEvent.isCtrlPressed()) {
                                            fa(5);
                                            ba();
                                            return true;
                                        }
                                    }
                                }
                                if (i10 == 82 || keyEvent.isAltPressed()) {
                                    eb();
                                    return true;
                                }
                            } else if (keyEvent.isCtrlPressed()) {
                                fa(keyEvent.isShiftPressed() ? 10 : 11);
                                return true;
                            }
                        } else if (keyEvent.isCtrlPressed()) {
                            fa(9);
                            return true;
                        }
                    } else if (keyEvent.isCtrlPressed()) {
                        fa(1);
                        return true;
                    }
                } else if (keyEvent.isCtrlPressed()) {
                    fa(4);
                    return true;
                }
            } else if (keyEvent.isCtrlPressed() && keyEvent.isShiftPressed()) {
                fa(7);
                return true;
            }
        } else if (keyEvent.isAltPressed()) {
            this.f2747m0.V0();
            return true;
        }
        return false;
    }

    public final void za() {
        if (Build.VERSION.SDK_INT < 21) {
            return;
        }
        this.f2762t1 = z8.l3.l(I());
        this.f2760s1 = this.U0;
    }

    public final void zb() {
        if (u9.d.m(I(), G8())) {
            pc.a.a("is in home page, change color for homepage", new Object[0]);
            this.U0 = g6.y.H(this.U0);
            h0(0);
        }
    }
}
