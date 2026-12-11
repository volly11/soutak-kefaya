package com.ousha.voiceaccess.fix;

import com.ousha.voiceaccess.data.TaughtStore;
import java.util.ArrayList;
import java.util.List;

/** 1.0.9: static taught-rows cache. TaughtStore is constructed at 8
 *  sites (service + teach UI), single process, so a static volatile
 *  holder is coherent. Invalidated on every write path. */
public final class TaughtCache {
    private static volatile List<TaughtStore.TaughtRow> rows;

    private TaughtCache() {}

    public static List<TaughtStore.TaughtRow> rows(TaughtStore store) {
        List<TaughtStore.TaughtRow> r = rows;
        if (r != null) return new ArrayList<TaughtStore.TaughtRow>(r);
        synchronized (TaughtCache.class) {
            r = rows;
            if (r == null) {
                r = store.queryRows();
                rows = r;
            }
            return new ArrayList<TaughtStore.TaughtRow>(r);
        }
    }

    public static void invalidate() {
        rows = null;
    }
}
