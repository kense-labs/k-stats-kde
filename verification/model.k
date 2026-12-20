import std;
import math;
import stats_kde from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let bws = [0.0, 0.5, 2.0];
    for n in 0..4 {
        var xs: f64[>..] = [];
        for i in 0..n { xs.push(i * 1.0); }
        for bi in 0..3 {
            let bw = bws[bi];
            let res = stats_kde::estimate_density(xs[..], bw, 0.0);
            let exp = n >= 1 && bw > 0.0;
            let post = if exp {
                res.rc == 0 && res.samples == n && res.density > 0.0 && is_finite(res.density)
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
