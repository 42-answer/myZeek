event ModbusRTU::modbus_rtu_device_identification_response(
    c: connection,
    slave: count,
    num_objects: count
)
{
    print fmt(
        "slave=%d num_objects=%d",
        slave,
        num_objects
    );
}
