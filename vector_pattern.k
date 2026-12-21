namespace vector_pattern;

import std;
import .internal.vector_pattern_core;

struct PatternSpec {
    tile_w: i64 = 8,
    tile_h: i64 = 8,
    x:      i64 = 0,
    y:      i64 = 0,
    mode:   i64 = 0,
}

struct PatternCoord {
    ok: bool = false,
    rc: i64  = 0,
    u:  i64  = 0,
    v:  i64  = 0,
}

inline fn pattern_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_tile_dimensions"; }
    if rc == 2 { return "invalid_wrap_mode"; }
    return "unknown_error";
}

inline fn tile_pattern(req: PatternSpec&) -> PatternCoord {
    if req.tile_w <= 0 || req.tile_h <= 0 {
        return PatternCoord { ok: false, rc: 1, .. };
    }
    if req.mode < 0 || req.mode > 2 {
        return PatternCoord { ok: false, rc: 2, .. };
    }
    return PatternCoord {
        ok: true,
        rc: 0,
        u:  vector_pattern_core::wrap_coord(req.x, req.tile_w, req.mode),
        v:  vector_pattern_core::wrap_coord(req.y, req.tile_h, req.mode),
    };
}
