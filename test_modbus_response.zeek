event ModbusRTU::modbus_rtu_response(
    c: connection,
    slave: count,
    func: count,
    byte_count: count)
{
    print fmt(
        "Response: slave=%d func=%d byte_count=%d",
        slave,
        func,
        byte_count
    );
}
