namespace nn_loader;

import std;
import .internal.nn_loader_core;

struct LoaderState {
    total:      i64  = 0,
    batch_size: i64  = 1,
    cursor:     i64  = 0,
    drop_last:  bool = false,
}

struct BatchSlice {
    ok:    bool = false,
    rc:    i64  = 0,
    start: i64  = 0,
    end:   i64  = 0,
    size:  i64  = 0,
}

inline fn loader_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid loader configuration"; }
    return "epoch exhausted";
}

inline fn next_batch(st: LoaderState&) -> BatchSlice {
    if st.total < 1 || st.batch_size < 1 || st.cursor < 0 || st.cursor > st.total {
        return BatchSlice { ok: false, rc: 1, .. };
    }
    let remain = st.total - st.cursor;
    if remain <= 0 {
        return BatchSlice { ok: false, rc: 2, .. };
    }
    let drop_last = st.drop_last;
    let batch_size = st.batch_size;
    if drop_last && remain < batch_size {
        return BatchSlice { ok: false, rc: 2, .. };
    }
    let take = nn_loader_core::min_i64(batch_size, remain);
    let s = st.cursor;
    st.cursor = s + take;
    return BatchSlice { ok: true, rc: 0, start: s, end: s + take, size: take };
}
