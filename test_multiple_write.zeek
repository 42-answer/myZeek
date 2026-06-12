event ModbusRTU::modbus_rtu_multiple_write(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count,
    byte_count: count
)
{
    local operation = "Unknown";

    if ( func == 15 )
        operation = "Write Multiple Coils";

    else if ( func == 16 )
        operation = "Write Multiple Registers";

    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=func,
         $operation=operation,
         $start_reg=start_reg,
         $quantity=quantity,
         $byte_count=byte_count]
    );
}
