event ModbusRTU::modbus_rtu_frame(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count
)
{
    print fmt(
        "REQUEST slave=%d func=%d",
        slave,
        func
    );
}

event ModbusRTU::modbus_rtu_response(
    c: connection,
    slave: count,
    func: count,
    byte_count: count
)
{
    print fmt(
        "RESPONSE slave=%d func=%d",
        slave,
        func
    );
}
