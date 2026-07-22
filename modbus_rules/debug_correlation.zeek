global request_map: table[string] of count;

event ModbusRTU::modbus_rtu_frame(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count
)
{
    request_map[c$uid] = start_reg;

    print fmt(
        "REQUEST uid=%s reg=0x%x",
        c$uid,
        start_reg
    );
}

event ModbusRTU::modbus_rtu_register_response(
    c: connection,
    slave: count,
    func: count,
    regs: vector of count
)
{
    if ( c$uid in request_map )
    {
        print fmt(
            "RESPONSE uid=%s matched_reg=0x%x count=%d",
            c$uid,
            request_map[c$uid],
            |regs|
        );
    }

    else
    {
        print fmt(
            "RESPONSE uid=%s NO_MATCH",
            c$uid
        );
    }
}
