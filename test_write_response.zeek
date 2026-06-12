event ModbusRTU::modbus_rtu_write_response(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity_or_value: count
)
{
    local operation = "Write Response";

    if ( func == 5 )
        operation = "Write Single Coil Response";

    else if ( func == 6 )
        operation = "Write Single Register Response";

    else if ( func == 15 )
        operation = "Write Multiple Coils Response";

    else if ( func == 16 )
        operation = "Write Multiple Registers Response";

    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=func,
         $operation=operation,
         $start_reg=start_reg,
         $value_or_quantity=quantity_or_value]
    );
}
