package com.noobjsk.capture;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.text.TextUtils;
import f8.h;
import java.io.File;
import java.util.ArrayList;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.simpleframework.xml.strategy.Name;

/* loaded from: classes.dex */
public class CapStore extends SQLiteOpenHelper {
    public static final int ATTACH_FAILED = 0;
    public static final int ATTACH_PARKED = 2;
    public static final int ATTACH_STORED = 1;
    public static final int BODY_CAP = 1048576;
    public static final String DB_NAME = "noobjsk_capture.db";
    public static final int DB_VERSION = 4;
    private static CapStore INSTANCE = null;
    private static final int PEND_MAX = 64;
    private static final long PEND_TTL_MS = 30000;
    public static final int RB_CAPTURED = 1;
    public static final int RB_NONE = 0;
    public static final int RB_UNAVAILABLE = 2;
    public static final int RS_BRIDGE = 2;
    public static final int RS_DOM = 3;
    public static final int RS_NONE = 0;
    public static final int RS_WIRE = 1;
    public static final long STORE_CAP = 209715200;
    public static final String T_ENTRY = "entries";
    public static final String T_HOST = "hosts";
    private final LinkedHashMap<String, Object[]> pending;
    public static volatile String lastError = "";
    public static volatile int insertsFailed = 0;
    public static volatile int attachMiss = 0;
    public static volatile int pendingParked = 0;
    public static volatile int pendingDrained = 0;

    public static class Entry {
        public boolean bookmark;
        public int closeCode;
        public long duration;
        public long id;
        public boolean isBinary;
        public long origSize;
        public boolean reqBodyB64;
        public boolean respBodyB64;
        public long size;
        public int status;
        public boolean truncated;
        public long ts;
        public String method = "GET";
        public String url = "";
        public String host = "";
        public String path = "";
        public String reqHeaders = "";
        public String reqBody = "";
        public int reqBodyState = 0;
        public String reqBodyEnc = "";
        public String respHeaders = "";
        public String respBody = "";
        public int respSrc = 0;
        public String contentType = "";
        public String mime = "";
        public String rtype = "";
        public String wsFrames = "";
        public String contentEncoding = "";
        public String note = "";
    }

    private static String pendKey(String str, String str2) {
        return (str == null ? "GET" : str.toUpperCase(Locale.US)) + " " + norm(str2);
    }

    private void park(String str, String str2, String str3, boolean z10, String str4) {
        try {
            synchronized (this.pending) {
                LinkedHashMap<String, Object[]> linkedHashMap = this.pending;
                String pendKey = pendKey(str, str2);
                Object[] objArr = new Object[4];
                objArr[0] = str3;
                objArr[1] = Boolean.valueOf(z10);
                if (str4 == null) {
                    str4 = "text";
                }
                objArr[2] = str4;
                objArr[3] = Long.valueOf(System.currentTimeMillis());
                linkedHashMap.put(pendKey, objArr);
                while (linkedHashMap.size() > PEND_MAX) {
                    linkedHashMap.remove(linkedHashMap.keySet().iterator().next());
                }
            }
            pendingParked++;
        } catch (Throwable th) {
        }
    }

    private boolean drainPending(SQLiteDatabase sQLiteDatabase, long j10, Entry entry) {
        Object[] remove;
        if (j10 <= 0) {
            return false;
        }
        try {
            synchronized (this.pending) {
                remove = this.pending.remove(pendKey(entry.method, entry.url));
            }
            if (remove == null) {
                return false;
            }
            try {
                if (System.currentTimeMillis() - ((Long) remove[3]).longValue() > PEND_TTL_MS) {
                    return false;
                }
                ContentValues contentValues = new ContentValues();
                contentValues.put("req_body", (String) remove[0]);
                contentValues.put("req_body_b64", Integer.valueOf(((Boolean) remove[1]).booleanValue() ? 1 : 0));
                contentValues.put("req_body_state", (Integer) 1);
                contentValues.put("req_body_enc", (String) remove[2]);
                sQLiteDatabase.update(T_ENTRY, contentValues, "id=?", new String[]{String.valueOf(j10)});
                pendingDrained++;
                return true;
            } catch (Throwable th) {
                lastError = "drainPending: " + th.getClass().getSimpleName();
                return false;
            }
        } catch (Throwable th2) {
            return false;
        }
    }

    public static synchronized CapStore get(Context context) {
        CapStore capStore;
        synchronized (CapStore.class) {
            if (INSTANCE == null) {
                INSTANCE = new CapStore(context.getApplicationContext());
            }
            capStore = INSTANCE;
        }
        return capStore;
    }

    public CapStore(Context context) {
        super(context, DB_NAME, (SQLiteDatabase.CursorFactory) null, 4);
        this.pending = new LinkedHashMap<String, Object[]>() { // from class: com.noobjsk.capture.CapStore.1
            @Override // java.util.LinkedHashMap
            protected boolean removeEldestEntry(Map.Entry<String, Object[]> entry) {
                return size() > CapStore.PEND_MAX;
            }
        };
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL("CREATE TABLE entries (id INTEGER PRIMARY KEY AUTOINCREMENT,ts INTEGER NOT NULL,method TEXT,url TEXT,host TEXT,path TEXT,req_headers TEXT,req_body TEXT,req_body_b64 INTEGER DEFAULT 0,req_body_state INTEGER DEFAULT 0,req_body_enc TEXT,status INTEGER DEFAULT 0,resp_headers TEXT,resp_body TEXT,resp_body_b64 INTEGER DEFAULT 0,resp_src INTEGER DEFAULT 0,content_type TEXT,size INTEGER DEFAULT 0,orig_size INTEGER DEFAULT 0,duration INTEGER DEFAULT 0,truncated INTEGER DEFAULT 0,is_binary INTEGER DEFAULT 0,mime TEXT,rtype TEXT,bookmark INTEGER DEFAULT 0,ws_frames TEXT,close_code INTEGER DEFAULT 0,content_encoding TEXT,note TEXT)");
        sQLiteDatabase.execSQL("CREATE INDEX idx_ts ON entries (ts DESC)");
        sQLiteDatabase.execSQL("CREATE INDEX idx_host ON entries (host)");
        sQLiteDatabase.execSQL("CREATE INDEX idx_bm ON entries (bookmark)");
        sQLiteDatabase.execSQL("CREATE TABLE hosts (host TEXT PRIMARY KEY,count INTEGER DEFAULT 0,last_ts INTEGER DEFAULT 0)");
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i10, int i11) {
        if (i10 < 2) {
            addCol(sQLiteDatabase, "rtype", "TEXT");
            addCol(sQLiteDatabase, "req_body_state", "INTEGER DEFAULT 0");
        }
        if (i10 < 3) {
            addCol(sQLiteDatabase, "req_body_enc", "TEXT");
            addCol(sQLiteDatabase, "resp_src", "INTEGER DEFAULT 0");
            addCol(sQLiteDatabase, "bookmark", "INTEGER DEFAULT 0");
            addCol(sQLiteDatabase, "ws_frames", "TEXT");
            addCol(sQLiteDatabase, "close_code", "INTEGER DEFAULT 0");
            try {
                sQLiteDatabase.execSQL("CREATE INDEX IF NOT EXISTS idx_bm ON entries (bookmark)");
            } catch (Throwable th) {
            }
        }
        if (i10 < 4) {
            addCol(sQLiteDatabase, "content_encoding", "TEXT");
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onOpen(SQLiteDatabase sQLiteDatabase) {
        super.onOpen(sQLiteDatabase);
        ensureColumns(sQLiteDatabase);
        repairEmptyHosts(sQLiteDatabase);
    }

    private static void repairEmptyHosts(SQLiteDatabase sQLiteDatabase) {
        Cursor cursor = null;
        try {
            cursor = sQLiteDatabase.rawQuery("SELECT id,url FROM entries WHERE host IS NULL OR host='' LIMIT 500", null);
            ArrayList arrayList = new ArrayList();
            while (cursor.moveToNext()) {
                long j10 = cursor.getLong(0);
                String string = cursor.getString(1);
                String hostOf = CapHook.hostOf(string);
                if (hostOf != null && hostOf.length() != 0) {
                    arrayList.add(new Object[]{hostOf, CapHook.pathOf(string), Long.valueOf(j10)});
                }
            }
            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                Object[] objArr = (Object[]) arrayList.get(i10);
                try {
                    sQLiteDatabase.execSQL("UPDATE entries SET host=?, path=? WHERE id=?", new Object[]{objArr[0], objArr[1], objArr[2]});
                } catch (Throwable th) {
                }
            }
            if (cursor == null) {
                return;
            }
        } catch (Throwable th2) {
            if (cursor == null) {
                return;
            }
        }
        cursor.close();
    }

    private static void ensureColumns(SQLiteDatabase sQLiteDatabase) {
        addCol(sQLiteDatabase, "rtype", "TEXT");
        addCol(sQLiteDatabase, "req_body_state", "INTEGER DEFAULT 0");
        addCol(sQLiteDatabase, "req_body_enc", "TEXT");
        addCol(sQLiteDatabase, "resp_src", "INTEGER DEFAULT 0");
        addCol(sQLiteDatabase, "bookmark", "INTEGER DEFAULT 0");
        addCol(sQLiteDatabase, "ws_frames", "TEXT");
        addCol(sQLiteDatabase, "close_code", "INTEGER DEFAULT 0");
        addCol(sQLiteDatabase, "content_encoding", "TEXT");
        try {
            sQLiteDatabase.execSQL("CREATE INDEX IF NOT EXISTS idx_bm ON entries (bookmark)");
        } catch (Throwable th) {
        }
        try {
            sQLiteDatabase.execSQL("CREATE INDEX IF NOT EXISTS idx_ts ON entries (ts DESC)");
        } catch (Throwable th2) {
        }
        try {
            sQLiteDatabase.execSQL("CREATE INDEX IF NOT EXISTS idx_host ON entries (host)");
        } catch (Throwable th3) {
        }
    }

    private static void addCol(SQLiteDatabase sQLiteDatabase, String str, String str2) {
        try {
            sQLiteDatabase.execSQL("ALTER TABLE entries ADD COLUMN " + str + " " + str2);
        } catch (Throwable th) {
        }
    }

    public long insert(Entry entry) {
        long j10 = -1;
        try {
            SQLiteDatabase writableDatabase = getWritableDatabase();
            try {
                ContentValues contentValues = new ContentValues();
                contentValues.put("ts", Long.valueOf(entry.ts));
                contentValues.put("method", entry.method);
                contentValues.put("url", entry.url);
                contentValues.put("host", entry.host);
                contentValues.put("path", entry.path);
                contentValues.put("req_headers", entry.reqHeaders);
                contentValues.put("req_body", entry.reqBody);
                contentValues.put("req_body_b64", Integer.valueOf(entry.reqBodyB64 ? 1 : 0));
                contentValues.put("req_body_state", Integer.valueOf(entry.reqBodyState));
                contentValues.put("req_body_enc", entry.reqBodyEnc);
                contentValues.put("status", Integer.valueOf(entry.status));
                contentValues.put("resp_headers", entry.respHeaders);
                contentValues.put("resp_body", entry.respBody);
                contentValues.put("resp_body_b64", Integer.valueOf(entry.respBodyB64 ? 1 : 0));
                contentValues.put("resp_src", Integer.valueOf(entry.respSrc));
                contentValues.put("content_type", entry.contentType);
                contentValues.put("size", Long.valueOf(entry.size));
                contentValues.put("orig_size", Long.valueOf(entry.origSize));
                contentValues.put("duration", Long.valueOf(entry.duration));
                contentValues.put("truncated", Integer.valueOf(entry.truncated ? 1 : 0));
                contentValues.put("is_binary", Integer.valueOf(entry.isBinary ? 1 : 0));
                contentValues.put("mime", entry.mime);
                contentValues.put("rtype", entry.rtype);
                contentValues.put("bookmark", Integer.valueOf(entry.bookmark ? 1 : 0));
                contentValues.put("ws_frames", entry.wsFrames);
                contentValues.put("close_code", Integer.valueOf(entry.closeCode));
                contentValues.put("content_encoding", entry.contentEncoding);
                contentValues.put("note", entry.note);
                j10 = writableDatabase.insert(T_ENTRY, null, contentValues);
                if (j10 > 0) {
                    drainPending(writableDatabase, j10, entry);
                }
                writableDatabase.execSQL("INSERT INTO hosts (host,count,last_ts) VALUES (?,1,?) ON CONFLICT(host) DO UPDATE SET count=count+1, last_ts=?", new Object[]{entry.host, Long.valueOf(entry.ts), Long.valueOf(entry.ts)});
            } catch (Throwable th) {
                lastError = "insert(" + entry.method + " " + entry.host + "): " + th.getClass().getSimpleName() + ": " + th.getMessage();
                insertsFailed++;
            }
            try {
                enforceCap(writableDatabase);
            } catch (Throwable th2) {
            }
            return j10;
        } catch (Throwable th3) {
            return -1L;
        }
    }

    public String diagnostics() {
        return "insertsFailed=" + insertsFailed + " attachMiss=" + attachMiss + " parked=" + pendingParked + " drained=" + pendingDrained + ((lastError == null || lastError.length() == 0) ? "" : " | lastError=" + lastError);
    }

    public boolean attachRequestBody(String str, String str2, String str3, boolean z10) {
        return attachRequestBody(str, str2, str3, z10, "text");
    }

    public boolean attachRequestBody(String str, String str2, String str3, boolean z10, String str4) {
        return attachRequestBody2(str, str2, str3, z10, str4) == 1;
    }

    public int attachRequestBody2(String str, String str2, String str3, boolean z10, String str4) {
        if (str2 == null || str2.length() == 0) {
            return 0;
        }
        Cursor cursor = null;
        try {
            SQLiteDatabase readableDatabase = getReadableDatabase();
            String str5 = "SELECT id FROM entries WHERE (" + urlMatch() + ") AND UPPER(method)=UPPER(?) ORDER BY id DESC LIMIT 1";
            String[] strArr = new String[3];
            strArr[0] = norm(str2);
            strArr[1] = str2;
            strArr[2] = str == null ? "GET" : str;
            Cursor rawQuery = readableDatabase.rawQuery(str5, strArr);
            if (!rawQuery.moveToNext()) {
                park(str, str2, str3, z10, str4);
                if (rawQuery != null) {
                    rawQuery.close();
                }
                return 2;
            }
            long j10 = rawQuery.getLong(0);
            ContentValues contentValues = new ContentValues();
            contentValues.put("req_body", str3);
            contentValues.put("req_body_b64", Integer.valueOf(z10 ? 1 : 0));
            contentValues.put("req_body_state", (Integer) 1);
            if (str4 == null) {
                str4 = "text";
            }
            contentValues.put("req_body_enc", str4);
            if (getWritableDatabase().update(T_ENTRY, contentValues, "id=?", new String[]{String.valueOf(j10)}) != 0) {
                if (rawQuery != null) {
                    rawQuery.close();
                }
                return 1;
            }
            attachMiss++;
            if (rawQuery != null) {
                rawQuery.close();
            }
            return 0;
        } catch (Throwable th) {
            try {
                lastError = "attachRequestBody2: " + th.getClass().getSimpleName() + ": " + th.getMessage();
                return 0;
            } finally {
                if (0 != 0) {
                    cursor.close();
                }
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:48:0x00fd, code lost:
    
        if (r1 != null) goto L51;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x0106, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x0103, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x0101, code lost:
    
        if (r1 == null) goto L52;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean attachResponse(String str, String str2, int i10, String str3, String str4, boolean z10) {
        if (str2 == null || str2.length() == 0) {
            return false;
        }
        Cursor cursor = null;
        try {
            SQLiteDatabase readableDatabase = getReadableDatabase();
            String str5 = "SELECT id, resp_src FROM entries WHERE (" + urlMatch() + ") AND UPPER(method)=UPPER(?) ORDER BY id DESC LIMIT 1";
            String[] strArr = new String[3];
            strArr[0] = norm(str2);
            strArr[1] = str2;
            if (str == null) {
                str = "GET";
            }
            strArr[2] = str;
            cursor = readableDatabase.rawQuery(str5, strArr);
            if (cursor.moveToNext()) {
                long j10 = cursor.getLong(0);
                if (cursor.getInt(1) == 2) {
                    if (cursor != null) {
                        cursor.close();
                    }
                    return false;
                }
                ContentValues contentValues = new ContentValues();
                if (i10 > 0) {
                    contentValues.put("status", Integer.valueOf(i10));
                }
                if (str3 != null && str3.length() > 0) {
                    contentValues.put("resp_headers", str3);
                }
                if (str4 != null && str4.length() > 0) {
                    int min = Math.min(str4.length(), BODY_CAP);
                    contentValues.put("resp_body", str4.substring(0, min));
                    contentValues.put("resp_body_b64", Integer.valueOf(z10 ? 1 : 0));
                    contentValues.put("size", Integer.valueOf(min));
                    contentValues.put("orig_size", Integer.valueOf(str4.length()));
                    contentValues.put("truncated", Integer.valueOf(str4.length() > min ? 1 : 0));
                    contentValues.put("is_binary", Integer.valueOf(z10 ? 1 : 0));
                }
                contentValues.put("resp_src", (Integer) 2);
                boolean z11 = getWritableDatabase().update(T_ENTRY, contentValues, "id=?", new String[]{String.valueOf(j10)}) > 0;
                if (cursor != null) {
                    cursor.close();
                }
                return z11;
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x00cd, code lost:
    
        if (r2 != null) goto L25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x00d6, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x00d3, code lost:
    
        r2.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x00d1, code lost:
    
        if (r2 == null) goto L26;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean attachDom(String str, String str2) {
        if (str == null || str.length() == 0 || str2 == null) {
            return false;
        }
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT id FROM entries WHERE (" + urlMatch() + ") AND rtype='document' ORDER BY id DESC LIMIT 1", new String[]{norm(str), str});
            if (cursor.moveToNext()) {
                long j10 = cursor.getLong(0);
                int min = Math.min(str2.length(), BODY_CAP);
                ContentValues contentValues = new ContentValues();
                contentValues.put("resp_body", str2.substring(0, min));
                contentValues.put("resp_body_b64", (Integer) 0);
                contentValues.put("resp_src", (Integer) 3);
                contentValues.put("size", Integer.valueOf(min));
                contentValues.put("orig_size", Integer.valueOf(str2.length()));
                contentValues.put("truncated", Integer.valueOf(str2.length() > min ? 1 : 0));
                contentValues.put("content_type", "text/html");
                contentValues.put("mime", "text/html");
                contentValues.put("note", "post-render DOM snapshot (outerHTML), not wire bytes");
                boolean z10 = getWritableDatabase().update(T_ENTRY, contentValues, "id=?", new String[]{String.valueOf(j10)}) > 0;
                if (cursor != null) {
                    cursor.close();
                }
                return z10;
            }
        } catch (Throwable th) {
        }
    }

    public long insertWebSocket(String str, String str2, int i10, long j10) {
        Entry entry = new Entry();
        entry.ts = j10;
        entry.method = "WS";
        entry.url = str;
        entry.host = CapHook.hostOf(str);
        entry.path = CapHook.pathOf(str);
        entry.rtype = "websocket";
        entry.status = 101;
        if (str2 == null) {
            str2 = "";
        }
        entry.wsFrames = str2;
        entry.closeCode = i10;
        entry.reqBodyState = 0;
        entry.respSrc = 0;
        entry.note = "websocket: handshake + text frames (binary frames not recorded)";
        return insert(entry);
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x0052, code lost:
    
        if (r1 != null) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x005b, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0058, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0056, code lost:
    
        if (r1 == null) goto L22;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean toggleBookmark(long j10) {
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT bookmark FROM entries WHERE id=?", new String[]{String.valueOf(j10)});
            if (cursor.moveToNext()) {
                boolean z10 = cursor.getInt(0) == 0;
                ContentValues contentValues = new ContentValues();
                contentValues.put("bookmark", Integer.valueOf(z10 ? 1 : 0));
                getWritableDatabase().update(T_ENTRY, contentValues, "id=?", new String[]{String.valueOf(j10)});
                if (cursor != null) {
                    cursor.close();
                }
                return z10;
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x001d, code lost:
    
        if (r1 != null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0026, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x0023, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0021, code lost:
    
        if (r1 == null) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int countBookmarks() {
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT COUNT(*) FROM entries WHERE bookmark=1", null);
            if (cursor.moveToFirst()) {
                int i10 = cursor.getInt(0);
                if (cursor != null) {
                    cursor.close();
                }
                return i10;
            }
        } catch (Throwable th) {
        }
    }

    private void enforceCap(SQLiteDatabase sQLiteDatabase) {
        File file = new File(sQLiteDatabase.getPath());
        if (file.length() <= STORE_CAP) {
            return;
        }
        for (int i10 = 0; i10 < 200 && file.length() > STORE_CAP; i10++) {
            sQLiteDatabase.execSQL("DELETE FROM entries WHERE id IN (SELECT id FROM entries WHERE bookmark=0 ORDER BY id ASC LIMIT 200)");
            file = new File(sQLiteDatabase.getPath());
        }
        try {
            sQLiteDatabase.execSQL("VACUUM");
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0036, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0034, code lost:
    
        if (r1 == null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:8:0x0030, code lost:
    
        if (r1 != null) goto L12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x0039, code lost:
    
        return r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public List<String[]> hosts() {
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT host, count FROM hosts ORDER BY count DESC, host ASC", null);
            while (cursor.moveToNext()) {
                arrayList.add(new String[]{cursor.getString(0), String.valueOf(cursor.getInt(1))});
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0026, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0024, code lost:
    
        if (r1 == null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:8:0x0020, code lost:
    
        if (r1 != null) goto L12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x0029, code lost:
    
        return r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Set<String> distinctHosts() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT DISTINCT host FROM entries WHERE host <> '' ORDER BY host ASC", null);
            while (cursor.moveToNext()) {
                linkedHashSet.add(cursor.getString(0));
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x001d, code lost:
    
        if (r1 != null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0026, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x0023, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0021, code lost:
    
        if (r1 == null) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int countAll() {
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT COUNT(*) FROM entries", null);
            if (cursor.moveToFirst()) {
                int i10 = cursor.getInt(0);
                if (cursor != null) {
                    cursor.close();
                }
                return i10;
            }
        } catch (Throwable th) {
        }
    }

    private static void filterClause(Set<String> set, int i10, StringBuilder sb2, List<String> list) {
        if (set == null || set.isEmpty()) {
            return;
        }
        boolean z10 = true;
        sb2.append(i10 == 1 ? " AND LOWER(host) IN (" : " AND LOWER(host) NOT IN (");
        for (String str : set) {
            if (str != null && str.length() != 0) {
                if (!z10) {
                    sb2.append(",");
                }
                sb2.append("?");
                list.add(str.toLowerCase());
                z10 = false;
            }
        }
        sb2.append(")");
    }

    private static void searchClause(String str, StringBuilder sb2, List<String> list) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        sb2.append(" AND (url LIKE ? OR path LIKE ? OR host LIKE ? OR resp_body LIKE ? OR req_body LIKE ?)");
        String str2 = "%" + str + "%";
        list.add(str2);
        list.add(str2);
        list.add(str2);
        list.add(str2);
        list.add(str2);
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x001d, code lost:
    
        if (r1 != null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0026, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x0023, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0021, code lost:
    
        if (r1 == null) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int countBookmarked() {
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT COUNT(*) FROM entries WHERE bookmark = 1", null);
            if (cursor.moveToFirst()) {
                int i10 = cursor.getInt(0);
                if (cursor != null) {
                    cursor.close();
                }
                return i10;
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0048, code lost:
    
        if (r6 != null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0051, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x004e, code lost:
    
        r6.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x004c, code lost:
    
        if (r6 == null) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int countFiltered(Set<String> set, int i10, String str) {
        StringBuilder sb2 = new StringBuilder(" WHERE 1=1");
        ArrayList arrayList = new ArrayList();
        filterClause(set, i10, sb2, arrayList);
        searchClause(str, sb2, arrayList);
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT COUNT(*) FROM entries" + ((Object) sb2), (String[]) arrayList.toArray(new String[0]));
            if (cursor.moveToFirst()) {
                int i11 = cursor.getInt(0);
                if (cursor != null) {
                    cursor.close();
                }
                return i11;
            }
        } catch (Throwable th) {
        }
    }

    private static String orderBy(int i10) {
        if (i10 == 1) {
            return " ORDER BY orig_size DESC, id DESC";
        }
        if (i10 == 2) {
            return " ORDER BY duration DESC, id DESC";
        }
        if (i10 == 3) {
            return " ORDER BY CASE WHEN status = 0 THEN 1 ELSE 0 END ASC, status DESC, id DESC";
        }
        return " ORDER BY id DESC";
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x00fe, code lost:
    
        if (r4 != null) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0107, code lost:
    
        return r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0104, code lost:
    
        r4.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0102, code lost:
    
        if (r4 == null) goto L25;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public List<Entry> query(Set<String> set, int i10, String str, int i11, int i12, int i13) {
        StringBuilder sb2 = new StringBuilder(" WHERE 1=1");
        ArrayList arrayList = new ArrayList();
        filterClause(set, i10, sb2, arrayList);
        searchClause(str, sb2, arrayList);
        arrayList.add(String.valueOf(i12));
        arrayList.add(String.valueOf(i13));
        ArrayList arrayList2 = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT id,ts,method,url,host,path,status,size,orig_size,duration,truncated,is_binary,content_type,mime,rtype,req_body_state,bookmark,resp_src FROM entries" + ((Object) sb2) + orderBy(i11) + " LIMIT ? OFFSET ?", (String[]) arrayList.toArray(new String[0]));
            while (cursor.moveToNext()) {
                Entry entry = new Entry();
                entry.id = cursor.getLong(0);
                boolean z10 = true;
                entry.ts = cursor.getLong(1);
                entry.method = cursor.getString(2);
                entry.url = cursor.getString(3);
                entry.host = cursor.getString(4);
                entry.path = cursor.getString(5);
                entry.status = cursor.getInt(6);
                entry.size = cursor.getLong(7);
                entry.origSize = cursor.getLong(8);
                entry.duration = cursor.getLong(9);
                entry.truncated = cursor.getInt(10) != 0;
                entry.isBinary = cursor.getInt(11) != 0;
                entry.contentType = cursor.getString(12);
                entry.mime = cursor.getString(13);
                entry.rtype = cursor.getString(14);
                entry.reqBodyState = cursor.getInt(15);
                if (cursor.getInt(16) == 0) {
                    z10 = false;
                }
                entry.bookmark = z10;
                entry.respSrc = cursor.getInt(17);
                arrayList2.add(entry);
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x0184, code lost:
    
        if (r7 != null) goto L37;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0190, code lost:
    
        return null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x018d, code lost:
    
        r7.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x018b, code lost:
    
        if (r7 == null) goto L38;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Entry get(long j10) {
        Cursor cursor;
        try {
            boolean z10 = true;
            cursor = getReadableDatabase().rawQuery("SELECT * FROM entries WHERE id=?", new String[]{String.valueOf(j10)});
            try {
                if (cursor.moveToNext()) {
                    Entry entry = new Entry();
                    entry.id = cursor.getLong(cursor.getColumnIndexOrThrow(Name.MARK));
                    entry.ts = cursor.getLong(cursor.getColumnIndexOrThrow("ts"));
                    entry.method = cursor.getString(cursor.getColumnIndexOrThrow("method"));
                    entry.url = cursor.getString(cursor.getColumnIndexOrThrow("url"));
                    entry.host = cursor.getString(cursor.getColumnIndexOrThrow("host"));
                    entry.path = cursor.getString(cursor.getColumnIndexOrThrow("path"));
                    entry.reqHeaders = cursor.getString(cursor.getColumnIndexOrThrow("req_headers"));
                    entry.reqBody = cursor.getString(cursor.getColumnIndexOrThrow("req_body"));
                    entry.reqBodyB64 = cursor.getInt(cursor.getColumnIndexOrThrow("req_body_b64")) != 0;
                    entry.reqBodyState = cursor.getInt(cursor.getColumnIndexOrThrow("req_body_state"));
                    entry.reqBodyEnc = str(cursor, "req_body_enc");
                    entry.status = cursor.getInt(cursor.getColumnIndexOrThrow("status"));
                    entry.respHeaders = cursor.getString(cursor.getColumnIndexOrThrow("resp_headers"));
                    entry.respBody = cursor.getString(cursor.getColumnIndexOrThrow("resp_body"));
                    entry.respBodyB64 = cursor.getInt(cursor.getColumnIndexOrThrow("resp_body_b64")) != 0;
                    entry.respSrc = intOf(cursor, "resp_src");
                    entry.contentType = cursor.getString(cursor.getColumnIndexOrThrow("content_type"));
                    entry.size = cursor.getLong(cursor.getColumnIndexOrThrow("size"));
                    entry.origSize = cursor.getLong(cursor.getColumnIndexOrThrow("orig_size"));
                    entry.duration = cursor.getLong(cursor.getColumnIndexOrThrow("duration"));
                    entry.truncated = cursor.getInt(cursor.getColumnIndexOrThrow("truncated")) != 0;
                    entry.isBinary = cursor.getInt(cursor.getColumnIndexOrThrow("is_binary")) != 0;
                    entry.mime = cursor.getString(cursor.getColumnIndexOrThrow("mime"));
                    entry.rtype = cursor.getString(cursor.getColumnIndexOrThrow("rtype"));
                    if (intOf(cursor, "bookmark") == 0) {
                        z10 = false;
                    }
                    entry.bookmark = z10;
                    entry.wsFrames = str(cursor, "ws_frames");
                    entry.closeCode = intOf(cursor, "close_code");
                    entry.note = cursor.getString(cursor.getColumnIndexOrThrow("note"));
                    entry.contentEncoding = str(cursor, "content_encoding");
                    if (cursor != null) {
                        cursor.close();
                    }
                    return entry;
                }
            } catch (Throwable th) {
            }
        } catch (Throwable th2) {
            cursor = null;
        }
    }

    private static String str(Cursor cursor, String str) {
        try {
            int columnIndex = cursor.getColumnIndex(str);
            return columnIndex < 0 ? "" : cursor.getString(columnIndex);
        } catch (Throwable th) {
            return "";
        }
    }

    private static int intOf(Cursor cursor, String str) {
        try {
            int columnIndex = cursor.getColumnIndex(str);
            if (columnIndex < 0) {
                return 0;
            }
            return cursor.getInt(columnIndex);
        } catch (Throwable th) {
            return 0;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x004c, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x004a, code lost:
    
        if (r1 == null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:8:0x0046, code lost:
    
        if (r1 != null) goto L12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x004f, code lost:
    
        return r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public List<String[]> hostStats() {
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT host, COUNT(*) AS n, COALESCE(SUM(orig_size),0) AS b, COALESCE(SUM(CASE WHEN status=0 OR status>=400 THEN 1 ELSE 0 END),0) AS e FROM entries WHERE host <> '' GROUP BY host ORDER BY n DESC, host ASC", null);
            while (cursor.moveToNext()) {
                arrayList.add(new String[]{cursor.getString(0), String.valueOf(cursor.getInt(1)), String.valueOf(cursor.getLong(2)), String.valueOf(cursor.getInt(3))});
            }
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0030, code lost:
    
        if (r1 != null) goto L13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x003e, code lost:
    
        return new long[]{0, 0, 0};
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0036, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0034, code lost:
    
        if (r1 == null) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public long[] totals() {
        Cursor cursor = null;
        try {
            cursor = getReadableDatabase().rawQuery("SELECT COUNT(*), COALESCE(SUM(orig_size),0), COALESCE(SUM(CASE WHEN status=0 OR status>=400 THEN 1 ELSE 0 END),0) FROM entries", null);
            if (cursor.moveToFirst()) {
                long[] jArr = {cursor.getLong(0), cursor.getLong(1), cursor.getLong(2)};
                if (cursor != null) {
                    cursor.close();
                }
                return jArr;
            }
        } catch (Throwable th) {
        }
    }

    public void clearAll() {
        try {
            SQLiteDatabase writableDatabase = getWritableDatabase();
            writableDatabase.execSQL("DELETE FROM entries");
            writableDatabase.execSQL("DELETE FROM hosts");
        } catch (Throwable th) {
        }
        try {
            getWritableDatabase().execSQL("VACUUM");
        } catch (Throwable th2) {
        }
    }

    public long dbSize() {
        try {
            return new File(getReadableDatabase().getPath()).length();
        } catch (Throwable th) {
            return 0L;
        }
    }

    public static long now() {
        return new Date().getTime();
    }

    public String probe(String str, String str2, String str3) {
        boolean z10;
        if (str2 == null) {
            return "000";
        }
        try {
            String hostOf = CapHook.hostOf(str2);
            try {
                z10 = hostAllowed(hostOf, str3);
            } catch (Throwable th) {
                z10 = false;
            }
            if (!z10) {
                return "00" + ((hostOf == null || hostOf.length() == 0) ? "e" : h.f5984v0);
            }
            Cursor cursor = null;
            try {
                SQLiteDatabase readableDatabase = getReadableDatabase();
                String str4 = "SELECT req_body_state FROM entries WHERE UPPER(method)=UPPER(?) AND (" + urlMatch() + ") ORDER BY id DESC LIMIT 1";
                String[] strArr = new String[3];
                if (str == null) {
                    str = "GET";
                }
                strArr[0] = str;
                strArr[1] = norm(str2);
                strArr[2] = str2;
                cursor = readableDatabase.rawQuery(str4, strArr);
            } catch (Throwable th2) {
                if (cursor == null) {
                    return "001";
                }
            }
            if (cursor.moveToNext()) {
                String str5 = "1" + cursor.getInt(0) + "1";
                if (cursor != null) {
                    cursor.close();
                }
                return str5;
            }
            if (cursor == null) {
                return "001";
            }
            cursor.close();
            return "001";
        } catch (Throwable th3) {
            return "000";
        }
    }

    private static boolean hostAllowed(String str, String str2) {
        if (str2 == null || str2.length() == 0) {
            return false;
        }
        int i10 = 0;
        while (i10 <= str2.length()) {
            int indexOf = str2.indexOf(44, i10);
            if (oneHostAllowed(str, (indexOf < 0 ? str2.substring(i10) : str2.substring(i10, indexOf)).trim())) {
                return true;
            }
            if (indexOf < 0) {
                break;
            }
            i10 = indexOf + 1;
        }
        return false;
    }

    private static boolean oneHostAllowed(String str, String str2) {
        if (str2 == null || str2.length() == 0) {
            return false;
        }
        String canonHost = canonHost(str);
        String canonHost2 = canonHost(str2);
        if (canonHost.length() == 0 || canonHost2.length() == 0) {
            return false;
        }
        return canonHost.equals(canonHost2) || canonHost.endsWith(new StringBuilder().append(".").append(canonHost2).toString()) || canonHost2.endsWith(new StringBuilder().append(".").append(canonHost).toString());
    }

    private static String canonHost(String str) {
        if (str == null) {
            return "";
        }
        String lowerCase = str.trim().toLowerCase(Locale.US);
        int indexOf = lowerCase.indexOf(58);
        if (indexOf > 0) {
            lowerCase = lowerCase.substring(0, indexOf);
        }
        return lowerCase.startsWith("www.") ? lowerCase.substring(4) : lowerCase;
    }

    private static String urlMatch() {
        return "url=? OR LOWER(url)=LOWER(?)";
    }

    static String norm(String str) {
        if (str == null) {
            return "";
        }
        int indexOf = str.indexOf(35);
        return indexOf >= 0 ? str.substring(0, indexOf) : str;
    }
}
