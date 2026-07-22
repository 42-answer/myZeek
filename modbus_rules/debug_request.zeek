event ModbusRTU::modbus_rtu_frame(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count
)
{
    print fmt(
        "REQUEST slave=%d func=%d reg=%d qty=%d",
        slave,
        func,
        start_reg,
        quantity
    );
}
