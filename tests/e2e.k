import std;
import observe_spans from "..";

fn main() {
    let p: i64[3] = [-1, 0, 1];
    let s: i64[3] = [0, 10, 20];
    let e: i64[3] = [100, 80, 50];
    let r = observe_spans::build_tree(3, p[..], s[..], e[..]);
    assert(r.ok && r.root_idx == 0 && r.max_depth == 2);

    let bad_e: i64[3] = [100, 80, 90]; // child 2 ends after parent 1 (80)
    let bad = observe_spans::build_tree(3, p[..], s[..], bad_e[..]);
    assert(!bad.ok && bad.rc == 4);
    assert(observe_spans::spans_diagnostic(bad.rc) == "child_time_outside_parent");
    assert(observe_spans::spans_diagnostic(99) == "unknown_error");
    let e1a = observe_spans::build_tree(0, p[..], s[..], e[..]);
    assert(!e1a.ok && e1a.rc == 1);
    let bad_s: i64[3] = [-1, 10, 20];
    let e1b = observe_spans::build_tree(3, p[..], bad_s[..], e[..]);
    assert(!e1b.ok && e1b.rc == 1);
    let p2: i64[3] = [-1, -1, 0];
    let e2 = observe_spans::build_tree(3, p2[..], s[..], e[..]);
    assert(!e2.ok && e2.rc == 2);
    let pc: i64[3] = [-1, 2, 1];
    let e3 = observe_spans::build_tree(3, pc[..], s[..], e[..]);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
