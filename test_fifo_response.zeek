event ModbusRTU::modbus_rtu_fifo_response(
    c: connection,
    slave: count,
    byte_count: count,
    fifo_count: count
)
{
    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=24,
         $operation="Read FIFO Queue Response",
         $byte_count=byte_count,
         $quantity=fifo_count]
    );
}
