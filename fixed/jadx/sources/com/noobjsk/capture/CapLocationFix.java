package com.noobjsk.capture;

import android.content.Context;
import android.content.SharedPreferences;

/**
 * One-time migration for existing installs upgrading to the location fix.
 *
 * Earlier builds defaulted the global "location access" policy to BLOCK
 * (webflag bit 2 clear in 0x5c0669d), so geolocation prompts never appeared.
 * New installs now default to ASK via 0x5c0669f; this migrates existing
 * installs' saved webflag once, without overriding a later explicit choice.
 */
public final class CapLocationFix {
    private static final String KEY = "loc_ask_migrated_v1";

    private CapLocationFix() {
    }

    public static void migrate(Context context) {
        try {
            if (context == null) return;
            SharedPreferences sp = context.getApplicationContext()
                    .getSharedPreferences("noobjsk_capture_prefs", 0);
            if (sp.getBoolean(KEY, false)) return;
            sp.edit().putBoolean(KEY, true).apply();

            w9.l cfg = pa.r.j();
            w9.p flags = cfg.g2();
            if (flags.b(2)) return; // already ASK (or explicitly configured)

            int updated = flags.a() | 2;
            flags.c(2, true);
            if (cfg instanceof w9.k) {
                ((w9.k) cfg).i3("webflag", updated);
            }
        } catch (Throwable ignored) {
        }
    }
}
