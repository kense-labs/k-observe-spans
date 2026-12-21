namespace observe_spans_core;

import std;

inline fn _k_at_i64(b: const i64[:], i: i64) -> i64 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn has_cycle(parents: const i64[:], n: i64, start: i64) -> bool {
    var cur = start;
    for _ in 0..n {
        let p = parents[cur];
        if p < 0 { return false; }
        if p >= n { return true; }
        cur = p;
    }
    return true;
}
