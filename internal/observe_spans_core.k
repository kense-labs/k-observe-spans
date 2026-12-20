namespace observe_spans_core;

import std;

fn has_cycle(parents: const i64[:], n: i64, start: i64) -> bool {
    var cur = start;
    for _ in 0..n {
        let p = parents[cur];
        if p < 0 { return false; }
        if p >= n { return true; }
        cur = p;
    }
    return true;
}
