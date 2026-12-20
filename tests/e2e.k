import std;
import industry_bacnet from "..";

fn main() {
    let p = industry_bacnet::read_point(0, 101, 225, 0);
    assert(p.ok && p.present_value == 225);

    let oos = industry_bacnet::read_point(0, 101, 0, 8);
    assert(!oos.ok && oos.rc == 2);
    assert(industry_bacnet::bacnet_diagnostic(oos.rc) == "point_fault_or_out_of_service");
    print("E2E OK");
}
