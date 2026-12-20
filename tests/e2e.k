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
    assert(vector_pattern::pattern_diagnostic(0) == "ok");
    assert(vector_pattern::pattern_diagnostic(1) == "invalid_tile_dimensions");
    assert(vector_pattern::pattern_diagnostic(2) == "invalid_wrap_mode");
    assert(vector_pattern::pattern_diagnostic(99) == "unknown_error");
    var cov_s_1 = vector_pattern::PatternSpec { tile_w: 8, tile_h: 8, x: -1, y: 9, mode: -1 };
    let cov_r_1 = vector_pattern::tile_pattern(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_c0 = vector_pattern::PatternSpec { tile_w: 8, tile_h: 8, x: -2, y: 10, mode: 2 };
    let cov_rc0 = vector_pattern::tile_pattern(cov_c0);
    assert(cov_rc0.ok && cov_rc0.u == 0 && cov_rc0.v == 7);
    var cov_cm = vector_pattern::PatternSpec { tile_w: 8, tile_h: 8, x: 3, y: 4, mode: 2 };
    let cov_rcm = vector_pattern::tile_pattern(cov_cm);
    assert(cov_rcm.ok && cov_rcm.u == 3 && cov_rcm.v == 4);
    var cov_re = vector_pattern::PatternSpec { tile_w: 8, tile_h: 8, x: 2, y: 3, mode: 1 };
    let cov_rre = vector_pattern::tile_pattern(cov_re);
    assert(cov_rre.ok && cov_rre.u == 2 && cov_rre.v == 3);
    print("E2E OK");
}
