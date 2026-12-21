namespace industry_bacnet_core;

import std;

inline fn valid_obj_type(t: i64) -> bool {
    return t >= 0 && t <= 5;
}
