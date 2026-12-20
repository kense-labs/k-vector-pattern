import std;
import vector_pattern from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tws: i64[2] = [0, 8];
    let xs:  i64[2] = [-3, 11];
    for twi in 0..2 {
        for mode in 0..4 {
            for xi in 0..2 {
                let tw = tws[twi];
                var p = vector_pattern::PatternSpec { tile_w: tw, tile_h: 8, x: xs[xi], y: 5, mode: mode };
                let res = vector_pattern::tile_pattern(p);
                let exp = (tw > 0) && (mode <= 2);
                let post = if exp {
                    res.rc == 0 && res.u >= 0 && res.u < tw && res.v >= 0 && res.v < 8
                } else {
                    res.rc > 0 && res.u == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
