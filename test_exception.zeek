event ModbusRTU::modbus_rtu_exception(
    c: connection,
    slave: count,
    func: count,
    code: count
)
{
    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=func,
         $operation="Exception Response",
         $exception_code=code]
    );
}
