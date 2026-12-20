import std;
import industry_bacnet from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let types: const i64[2] = [0, 9];
    let insts: const i64[2] = [1, -1];
    let flags: const i64[4] = [0, 1, 2, 8];
    for ti in 0..2 {
        for ii in 0..2 {
            for fi in 0..4 {
                let exp = types[ti] <= 5 && insts[ii] >= 0 && (flags[fi] & 10) == 0;
                let r = industry_bacnet::read_point(types[ti], insts[ii], 333, flags[fi]);
                let post = if exp { r.rc == 0 && r.present_value == 333 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
