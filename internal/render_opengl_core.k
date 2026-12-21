namespace render_opengl_core;

import std;

inline fn valid_msaa(s: i64) -> bool {
    return s == 1 || s == 2 || s == 4 || s == 8;
}

inline fn valid_gl_ver(es: bool, major: i64, minor: i64) -> bool {
    if es {
        return major >= 3 && minor >= 0;
    }
    return major > 3 || (major == 3 && minor >= 3);
}
