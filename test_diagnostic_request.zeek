event ModbusRTU::modbus_rtu_diagnostic_request(
    c: connection,
    slave: count,
    subfunction: count,
    data: count
)
{
    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=8,
         $operation="Diagnostic Request",
         $subfunction=subfunction,
         $value_or_quantity=data]
    );
}
