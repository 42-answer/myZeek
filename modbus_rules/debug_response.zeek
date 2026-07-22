event ModbusRTU::modbus_rtu_response(
    c: connection,
    slave: count,
    func: count,
    byte_count: count
)
{
    print fmt(
        "RESPONSE slave=%d func=%d bytes=%d",
        slave,
        func,
        byte_count
    );
}
