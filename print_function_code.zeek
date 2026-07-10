module MyPolicy;

export {

    redef enum Log::ID += { FUNCTION_LOG };

    type Info: record {
        ts: time &log;
        func: count &log;
    };
}

event zeek_init()
{
    Log::create_stream(
        MyPolicy::FUNCTION_LOG,
        [$columns=Info,
         $path="function_codes"]
    );
}

event ModbusRTU::modbus_rtu_frame(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count
)
{
    Log::write(
        MyPolicy::FUNCTION_LOG,
        [$ts=network_time(),
         $func=func]
    );
}
