module ModbusFlood;

export {

    redef enum Log::ID += {
        LOG
    };

    type Info: record {
        ts: time &log;
        uid: string &log;

        src_ip: addr &log;
        slave: count &log;
        request_count: count &log;
    };
}

global request_counter: table[addr] of count &default=0;

const FLOOD_THRESHOLD = 50;

event zeek_init()
{
    Log::create_stream(
        ModbusFlood::LOG,
        [$columns=Info,
         $path="modbus_flood"]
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
    local src = c$id$orig_h;

    ++request_counter[src];

    if ( request_counter[src] == FLOOD_THRESHOLD )
    {
        Log::write(
            ModbusFlood::LOG,
            [$ts=network_time(),
             $uid=c$uid,
             $src_ip=src,
             $slave=slave,
             $request_count=request_counter[src]]
        );
    }
}
