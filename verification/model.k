import std;
import render_opengl from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sams: i64[3] = [1, 3, 4];
    let deps: i64[2] = [24, 12];
    for es in 0..2 {
        for si in 0..3 {
            for di in 0..2 {
                let s = sams[si];
                let db = deps[di];
                var c = render_opengl::GlContextSpec { is_es: es == 1, major: 3, minor: 0, samples: s, depth_bits: db };
                let res = render_opengl::create_context(c);
                let exp = (es == 1) && (s == 1 || s == 4) && (db == 24);
                let post = if exp {
                    res.rc == 0 && res.version_code == 30 && res.samples == s
                } else {
                    res.rc > 0 && res.samples == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
