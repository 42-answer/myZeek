module MissingResponse;

export {

    redef enum Log::ID += {
        LOG
    };

    type Info: record {
        ts: time &log;

        slave: count &log;

        requests: count &log;
        responses: count &log;
        missing: count &log;
    };
}

global request_count: table[count] of count &default=0;
global response_count: table[count] of count &default=0;

event zeek_init()
{
    Log::create_stream(
        MissingResponse::LOG,
        [$columns=Info,
         $path="missing_response"]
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
    ++request_count[slave];
}

event ModbusRTU::modbus_rtu_response(
    c: connection,
    slave: count,
    func: count,
    byte_count: count
)
{
    ++response_count[slave];
}

event zeek_done()
{
    for ( slave in request_count )
    {
        local req = request_count[slave];
        local resp = response_count[slave];

        if ( req > resp )
        {
            Log::write(
                MissingResponse::LOG,
                [$ts=network_time(),
                 $slave=slave,
                 $requests=req,
                 $responses=resp,
                 $missing=req-resp]
            );
        }
    }
}
