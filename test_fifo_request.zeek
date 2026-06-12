event ModbusRTU::modbus_rtu_fifo_request(
    c: connection,
    slave: count,
    pointer_address: count
)
{
    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=24,
         $operation="Read FIFO Queue Request",
         $start_reg=pointer_address]
    );
}
