module CriticalRegisterWrite;

export {
    redef enum Log::ID += { LOG };

    type Info: record {
        ts: time &log;
        uid: string &log;

        slave: count &log;
        func: count &log;
        start_reg: count &log;
        quantity: count &log;

        register_name: string &log;
    };
}

event zeek_init()
{
    Log::create_stream(
        CriticalRegisterWrite::LOG,
        [$columns=Info,
         $path="critical_register_write"]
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
    local reg_name = "";

    if ( start_reg == 0x07EC )
        reg_name = "Register_0x07EC";

    else if ( start_reg == 0x07ED )
        reg_name = "Register_0x07ED";

    else
        return;

    Log::write(
        CriticalRegisterWrite::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $slave=slave,
         $func=func,
         $start_reg=start_reg,
         $quantity=quantity,
         $register_name=reg_name]
    );
}

