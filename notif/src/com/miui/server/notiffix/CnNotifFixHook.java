package com.miui.server.notiffix;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.SystemProperties;

import java.util.List;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Runtime-toggleable helper controlling CN HyperOS notification & background fixes
 * without altering global UI region or ro.product.mod_device.
 */
public final class CnNotifFixHook {
    public static final String PROP_ENABLE = "persist.sys.notiffix.enable";
    public static final String PROP_KEEP_GMS = "persist.sys.notiffix.keep_gms";
    public static final String PROP_BYPASS_BG = "persist.sys.notiffix.bypass_bg";
    public static final String PROP_SWIPE_PROTECT = "persist.sys.notiffix.swipe_protect";

    private static final String ACTION_C2DM_RECEIVE = "com.google.android.c2dm.intent.RECEIVE";
    private static final int MAX_CACHE_SIZE = 512;
    private static final ConcurrentHashMap<String, Boolean> sPushCache = new ConcurrentHashMap<>();

    private CnNotifFixHook() {
    }

    public static boolean isEnabled() {
        return SystemProperties.getBoolean(PROP_ENABLE, true);
    }

    public static boolean keepGms() {
        return isEnabled() && SystemProperties.getBoolean(PROP_KEEP_GMS, true);
    }

    public static boolean bypassBg() {
        return isEnabled() && SystemProperties.getBoolean(PROP_BYPASS_BG, true);
    }

    public static boolean protectSwipe() {
        return isEnabled() && SystemProperties.getBoolean(PROP_SWIPE_PROTECT, true);
    }

    /**
     * Used by PolicyManagerConfig to switch Greeze/Aurogon policy engine to
     * InternationalPolicyManager (unrestricting FCM/C2DM/Doze/jobs/network) while
     * leaving miui.os.Build.IS_INTERNATIONAL_BUILD untouched for UI.
     */
    public static boolean resolveCnModel(boolean stockCnModel) {
        if (bypassBg()) {
            return false;
        }
        return stockCnModel;
    }

    public static boolean resolveSetCnModel(boolean requestedCnModel) {
        if (bypassBg()) {
            return false;
        }
        return requestedCnModel;
    }

    public static boolean isProtectedGmsPackage(String pkg) {
        if (!keepGms() || pkg == null) {
            return false;
        }
        return "com.google.android.gms".equals(pkg)
                || "com.google.android.gsf".equals(pkg)
                || "com.android.vending".equals(pkg)
                || pkg.contains(".gms");
    }

    public static boolean isPushCapablePackage(Context ctx, String pkg) {
        if (pkg == null || pkg.isEmpty()) {
            return false;
        }
        if ("com.google.android.gms".equals(pkg)
                || "com.google.android.gsf".equals(pkg)
                || "com.android.vending".equals(pkg)
                || "com.xiaomi.xmsf".equals(pkg)) {
            return true;
        }
        Boolean cached = sPushCache.get(pkg);
        if (cached != null) {
            return cached.booleanValue();
        }
        if (ctx == null) {
            return false;
        }
        boolean result = false;
        try {
            PackageManager pm = ctx.getPackageManager();
            if (pm != null) {
                Intent intent = new Intent(ACTION_C2DM_RECEIVE);
                intent.setPackage(pkg);
                int flags = PackageManager.MATCH_DISABLED_COMPONENTS
                        | PackageManager.MATCH_DIRECT_BOOT_AWARE
                        | PackageManager.MATCH_DIRECT_BOOT_UNAWARE;
                List<ResolveInfo> receivers = pm.queryBroadcastReceivers(intent, flags);
                if (receivers != null && !receivers.isEmpty()) {
                    result = true;
                }
            }
        } catch (Throwable ignored) {
            return false;
        }
        if (sPushCache.size() >= MAX_CACHE_SIZE) {
            sPushCache.clear();
        }
        sPushCache.put(pkg, Boolean.valueOf(result));
        return result;
    }

    public static boolean shouldAllowStartOrRestart(Context ctx, String pkg) {
        if (!bypassBg()) {
            return false;
        }
        return isPushCapablePackage(ctx, pkg);
    }

    public static boolean shouldProtectOnSwipe(Context ctx, String pkg) {
        if (!protectSwipe()) {
            return false;
        }
        return isPushCapablePackage(ctx, pkg);
    }
}
