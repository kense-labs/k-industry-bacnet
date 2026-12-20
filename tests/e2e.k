import std;
import industry_bacnet from "..";

fn main() {
    let p = industry_bacnet::read_point(0, 101, 225, 0);
    assert(p.ok && p.present_value == 225);

    let oos = industry_bacnet::read_point(0, 101, 0, 8);
    assert(!oos.ok && oos.rc == 2);
    assert(industry_bacnet::bacnet_diagnostic(oos.rc) == "point_fault_or_out_of_service");

    let b1 = industry_bacnet::read_point(99, 101, 0, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(industry_bacnet::bacnet_diagnostic(0) == "ok");
    assert(industry_bacnet::bacnet_diagnostic(1) == "invalid_bacnet_object_or_instance");
    print("E2E OK");
}
