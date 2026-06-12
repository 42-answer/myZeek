event ModbusRTU::modbus_rtu_device_identification_request(
    c: connection,
    slave: count,
    read_device_id_code: count,
    object_id: count
)
{
    print fmt(
        "slave=%d read_device_id_code=%d object_id=%d",
        slave,
        read_device_id_code,
        object_id
    );
}
