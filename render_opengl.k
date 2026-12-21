namespace render_opengl;

import std;
import .internal.render_opengl_core;

struct GlContextSpec {
    is_es:      bool = false,
    major:      i64  = 4,
    minor:      i64  = 1,
    samples:    i64  = 4,
    depth_bits: i64  = 24,
}

struct GlContext {
    ok:           bool = false,
    rc:           i64  = 0,
    version_code: i64  = 0,
    samples:      i64  = 0,
}

inline fn opengl_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_gl_version"; }
    if rc == 2 { return "invalid_msaa_samples"; }
    if rc == 3 { return "invalid_depth_bits"; }
    return "unknown_error";
}

inline fn create_context(req: GlContextSpec&) -> GlContext {
    if !render_opengl_core::valid_gl_ver(req.is_es, req.major, req.minor) {
        return GlContext { ok: false, rc: 1, .. };
    }
    if !render_opengl_core::valid_msaa(req.samples) {
        return GlContext { ok: false, rc: 2, .. };
    }
    if req.depth_bits != 16 && req.depth_bits != 24 && req.depth_bits != 32 {
        return GlContext { ok: false, rc: 3, .. };
    }
    return GlContext { ok: true, rc: 0, version_code: req.major * 10 + req.minor, samples: req.samples };
}
