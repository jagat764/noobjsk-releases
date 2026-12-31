.class public abstract Lc8/kb;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# direct methods
.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 1
    sget v0, Lx7/u;->I8:I

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "javascript:(function(){var b=document.getElementsByTagName(\"img\"),f=b.length,d=0,e=new Set,a=[];a.push(\'<html><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width,initial-scale=1,user-scalable=1,minimal-ui\"><title>Images</title>\');a.push(\'<link href=\"https://fastly.jsdelivr.net/npm/viewerjs@1.11.7/dist/viewer.min.css\" rel=\"stylesheet\">\');a.push(\'<script src=\"https://fastly.jsdelivr.net/npm/viewerjs@1.11.7/dist/viewer.min.js\">\\x3c/script>\');a.push(\'<style type=\"text/css\">*{padding:0;margin:0}body{background-color:#fff}p{color:#000}@media (prefers-color-scheme:dark){body{background-color:#000}p{color:#fff}}#images img{display:block;margin:auto;text-align:center;max-width:100%}.viewer-backdrop{background-color:rgba(0,0,0,.9)}.viewer-toolbar>ul>li{width:32px;height:32px;padding:4px;box-sizing:border-box}.viewer-download{content:\"Download\";background-color:transparent;background-image:url(\\\'data:image/svg+xml,%3Csvg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"-494 -494 1500 1500\"%3E%3Cpath fill=\"%23fff\" d=\"M288 32c0-17.7-14.3-32-32-32s-32 14.3-32 32l0 242.7-73.4-73.4c-12.5-12.5-32.8-12.5-45.3 0s-12.5 32.8 0 45.3l128 128c12.5 12.5 32.8 12.5 45.3 0l128-128c12.5-12.5 12.5-32.8 0-45.3s-32.8-12.5-45.3 0L288 274.7 288 32zM64 352c-35.3 0-64 28.7-64 64l0 32c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-32c0-35.3-28.7-64-64-64l-101.5 0-45.3 45.3c-25 25-65.5 25-90.5 0L165.5 352 64 352zm368 56a24 24 0 1 1 0 48 24 24 0 1 1 0-48z\"/%3E%3C/svg%3E\\\');background-repeat:no-repeat;background-size:32px;color:transparent;display:block;font-size:0;line-height:0}</style>\');\na.push(\"</head><body>\");a.push(\'<div><ul id=\"images\">\');for(var c=0;c<f;c++)e.has(b[c].src)||(e.add(b[c].src),b[c].src&&99<b[c].height&&99<b[c].width&&(a.push(\'<li><img src=\"\'+b[c].src+\'\"/></li>\'),d++));a.push(\"</ul></div>\");0==d?alert(\"__NO_IMAGES__\"):(a.push(\'<script>var viewer = new Viewer(document.getElementById(\"images\"), {toolbar: {zoomIn: true, zoomOut: true, oneToOne: true, reset: true, prev: true, next: true, rotateLeft: true\'),a.push(\"},});\\x3c/script>\"),a.push(\"</body></html>\"),b=window.open(\"\"),\nb.document.write(a.join(\"\")),b.focus())})();"

    .line 8
    .line 9
    const-string v1, "__NO_IMAGES__"

    .line 10
    .line 11
    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method
