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
    print("E2E OK");
}
