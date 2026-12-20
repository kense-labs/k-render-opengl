import std;
import render_opengl from "..";

fn main() {
    var c = render_opengl::GlContextSpec { is_es: false, major: 3, minor: 3, samples: 4, depth_bits: 24 };
    let r = render_opengl::create_context(c);
    assert(r.ok && r.version_code == 33 && r.samples == 4);

    var bad = render_opengl::GlContextSpec { is_es: false, major: 3, minor: 3, samples: 3, depth_bits: 24 };
    let e = render_opengl::create_context(bad);
    assert(!e.ok && e.rc == 2);
    assert(render_opengl::opengl_diagnostic(e.rc) == "invalid_msaa_samples");
    assert(render_opengl::opengl_diagnostic(0) == "ok");
    assert(render_opengl::opengl_diagnostic(1) == "unsupported_gl_version");
    assert(render_opengl::opengl_diagnostic(2) == "invalid_msaa_samples");
    assert(render_opengl::opengl_diagnostic(3) == "invalid_depth_bits");
    assert(render_opengl::opengl_diagnostic(99) == "unknown_error");
    var cov_es = render_opengl::GlContextSpec { is_es: true, major: 3, minor: 0, samples: 4, depth_bits: 24 };
    assert(render_opengl::create_context(cov_es).ok);
    var cov_bv = render_opengl::GlContextSpec { is_es: true, major: 2, minor: 0, samples: 4, depth_bits: 24 };
    let cov_e1 = render_opengl::create_context(cov_bv);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    var cov_bd = render_opengl::GlContextSpec { is_es: false, major: 4, minor: 1, samples: 4, depth_bits: 8 };
    let cov_e3 = render_opengl::create_context(cov_bd);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
