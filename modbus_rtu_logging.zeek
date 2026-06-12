module ModbusRTU;

export {

    redef enum Log::ID += { LOG };

    type Info: record {

    ts: time &log;

    uid: string &log;

    id: conn_id &log;

    slave: count &log;

    func: count &log;

    operation: string &log;

    start_reg: count &log &optional;

    quantity: count &log &optional;

    byte_count: count &log &optional;

    exception_code: count &log &optional;

    subfunction: count &log &optional;

    and_mask: count &log &optional;

    or_mask: count &log &optional;

    value_or_quantity: count &log &optional;

    registers: vector of count &log &optional;
};
}

event zeek_init()
{
    Log::create_stream(
        ModbusRTU::LOG,
        [$columns=Info,
         $path="modbus_rtu"]);
}
