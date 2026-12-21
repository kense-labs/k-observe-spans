namespace observe_spans;

import std;
import .internal.observe_spans_core;

struct TreeResult {
    ok:        bool = false,
    rc:        i64  = 0,
    root_idx:  i64  = -1,
    max_depth: i64  = 0,
}

fn spans_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_span_count_or_time"; }
    if rc == 2 { return "missing_or_multiple_roots"; }
    if rc == 3 { return "orphan_or_cyclic_parent"; }
    if rc == 4 { return "child_time_outside_parent"; }
    return "unknown_error";
}

fn build_tree(n: i64, parents: const i64[:], ts_start: const i64[:], ts_end: const i64[:]) -> TreeResult {
    if n <= 0 || n > 8 {
        return TreeResult { ok: false, rc: 1, .. };
    }
    var roots:   i64 = 0;
    var root_id: i64 = -1;
    for i in 0..n {
        if ts_start[i] < 0 || ts_end[i] < ts_start[i] {
            return TreeResult { ok: false, rc: 1, .. };
        }
        if parents[i] == -1 {
            roots += 1;
            root_id = i;
        }
    }
    if roots != 1 {
        return TreeResult { ok: false, rc: 2, .. };
    }
    var max_d: i64 = 0;
    for i in 0..n {
        if observe_spans_core::has_cycle(parents, n, i) {
            return TreeResult { ok: false, rc: 3, .. };
        }
        let p = parents[i];
        if p >= 0 {
            if ts_start[i] < ts_start[p] || ts_end[i] > ts_end[p] {
                return TreeResult { ok: false, rc: 4, .. };
            }
        }
        var d: i64 = 0;
        var cur = i;
        while observe_spans_core::_k_at_i64(parents[..], cur) >= 0 {
            d += 1;
            cur = observe_spans_core::_k_at_i64(parents[..], cur);
        }
        if d > max_d { max_d = d; }
    }
    return TreeResult { ok: true, rc: 0, root_idx: root_id, max_depth: max_d };
}
