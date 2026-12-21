namespace industry_bacnet;

import std;
import .internal.industry_bacnet_core;

struct BacnetPoint {
    ok:            bool = false,
    rc:            i64  = 0,
    object_type:   i64  = 0,
    instance:      i64  = 0,
    present_value: i64  = 0,
}

inline fn bacnet_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_bacnet_object_or_instance"; }
    return "point_fault_or_out_of_service";
}

inline fn read_point(obj_type: i64, instance: i64, present_val: i64, status_flags: i64) -> BacnetPoint {
    // status_flags: bit0=IN_ALARM, bit1=FAULT(2), bit2=OVERRIDDEN, bit3=OUT_OF_SERVICE(8)
    if !industry_bacnet_core::valid_obj_type(obj_type) || instance < 0 || instance > 4194302 {
        return BacnetPoint { ok: false, rc: 1, .. };
    }
    if (status_flags & 10) != 0 {
        return BacnetPoint { ok: false, rc: 2, object_type: obj_type, instance: instance, present_value: -1 };
    }
    return BacnetPoint { ok: true, rc: 0, object_type: obj_type, instance: instance, present_value: present_val };
}
