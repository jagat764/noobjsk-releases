package x9;

import w9.p;

/* compiled from: r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db */
/* loaded from: classes.dex */
public class m implements g {

    /* renamed from: a, reason: collision with root package name */
    public final w9.m f13445a;

    /* renamed from: b, reason: collision with root package name */
    public final w9.l f13446b;

    public m(w9.m mVar, w9.l lVar) {
        this.f13445a = mVar;
        this.f13446b = lVar;
    }

    @Override // x9.g
    public void a() {
        p pVar = new p(0);
        p pVar2 = new p(96495263);
        pVar.I(this.f13445a.getBoolean("adblockplus", pVar2.g()));
        pVar.X(this.f13445a.getBoolean("locationaccess", pVar2.u()));
        pVar.f0(this.f13445a.getBoolean("passwords", pVar2.A()));
        pVar.W(this.f13445a.getBoolean("java", pVar2.t()));
        pVar.T(!this.f13445a.getBoolean("blockimages", !pVar2.q()));
        pVar.U(this.f13445a.getBoolean("imageswitch", pVar2.r()));
        pVar.V(this.f13445a.getBoolean("incognitoMode", pVar2.s()));
        pVar.P(this.f13445a.getBoolean("donottrack", pVar2.m()));
        pVar.e0(this.f13445a.getBoolean("datasaving", pVar2.z()));
        pVar.S(this.f13445a.getBoolean("smartback", pVar2.p()));
        pVar.R(!this.f13445a.getBoolean("ignoresecondarysslerror", !pVar2.o()));
        pVar.O(this.f13445a.getBoolean("requestdesktopsite", pVar2.l()));
        pVar.l0(this.f13445a.getBoolean("webpagedebug", pVar2.G()));
        pVar.M(true);
        pVar.h0(!this.f13445a.getBoolean("3rdcookies", pVar2.C()));
        pVar.J(this.f13445a.getBoolean("blockpopup", pVar2.h()));
        this.f13446b.g0(pVar);
        pc.a.a("upgrade web settings flag done, result: %s", Long.toBinaryString(pVar.a()));
    }

    @Override // x9.g
    public int b() {
        return 3;
    }
}
