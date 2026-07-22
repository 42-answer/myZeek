module UnsolicitedResponse;

export {

    redef enum Log::ID += {
        LOG
    };

    type Info: record {
        ts: time &log;

        slave: count &log;

        requests: count &log;
        responses: count &log;
        unsolicited: count &log;
    };
}

global request_count: table[count] of count &default=0;
global response_count: table[count] of count &default=0;

event zeek_init()
{
    Log::create_stream(
        UnsolicitedResponse::LOG,
        [$columns=Info,
         $path="unsolicited_response"]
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
    for ( slave in response_count )
    {
        local req = request_count[slave];
        local resp = response_count[slave];

        if ( resp > req )
        {
            Log::write(
                UnsolicitedResponse::LOG,
                [$ts=network_time(),
                 $slave=slave,
                 $requests=req,
                 $responses=resp,
                 $unsolicited=resp-req]
            );
        }
    }
}
