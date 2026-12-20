import std;
import observe_spans from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for topo in 0..4 {
        for c_end in 0..4 {
            for c_start in 0..2 {
                // topo 0: [-1,0,1], topo 1: [-1,0,0], topo 2: [-1,-1,0] (2 roots), topo 3: [-1,2,1] (cycle)
                var p: i64[3] = [-1, 0, 1];
                if topo == 1 { p[2] = 0; }
                else if topo == 2 { p[1] = -1; p[2] = 0; }
                else if topo == 3 { p[1] = 2; p[2] = 1; }
                let s: i64[3] = [10, if c_start == 0 { 5 } else { 20 }, 25];
                let e: i64[3] = [100, 70, if c_end == 0 { 20 } else if c_end == 1 { 60 } else if c_end == 2 { 80 } else { 110 }];
                let time_ok = c_start == 1 && (c_end == 1 || (topo == 1 && c_end == 2));
                let exp = (topo == 0 || topo == 1) && time_ok;
                let r = observe_spans::build_tree(3, p[..], s[..], e[..]);
                let want_d = if topo == 0 { 2 } else { 1 };
                let post = if exp {
                    r.rc == 0 && r.root_idx == 0 && r.max_depth == want_d
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
