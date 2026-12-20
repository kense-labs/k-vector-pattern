import std;
import vector_pattern from "..";

fn main() {
    var p = vector_pattern::PatternSpec { tile_w: 8, tile_h: 8, x: -1, y: 9, mode: 0 };
    let r = vector_pattern::tile_pattern(p);
    assert(r.ok && r.u == 7 && r.v == 1);

    var bad = vector_pattern::PatternSpec { tile_w: 0, tile_h: 8, x: 1, y: 1, mode: 0 };
    let e = vector_pattern::tile_pattern(bad);
    assert(!e.ok && e.rc == 1);
    assert(vector_pattern::pattern_diagnostic(e.rc) == "invalid_tile_dimensions");

    var rf = vector_pattern::PatternSpec { tile_w: 8, tile_h: 8, x: 8, y: -1, mode: 1 };
    let r2 = vector_pattern::tile_pattern(rf);
    assert(r2.ok && r2.u == 7 && r2.v == 0);
    print("E2E OK");
}
