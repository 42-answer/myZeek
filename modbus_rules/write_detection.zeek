module ModbusWrite;

export {
    redef enum Log::ID += { LOG };

    type Info: record {
        ts: time &log;
        uid: string &log;

        slave: count &log;
        func: count &log;
        start_reg: count &log;
        quantity: count &log;
    };
}

event zeek_init()
{
    Log::create_stream(
        ModbusWrite::LOG,
        [$columns=Info,
         $path="modbus_write"]
    );
}

event ModbusRTU::modbus_rtu_multiple_write(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count,
    byte_count: count
)
{
    Log::write(
        ModbusWrite::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $slave=slave,
         $func=func,
         $start_reg=start_reg,
         $quantity=quantity]
    );
}
