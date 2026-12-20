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
    print("E2E OK");
}
