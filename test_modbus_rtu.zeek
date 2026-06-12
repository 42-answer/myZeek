event ModbusRTU::modbus_rtu_frame(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count)
{
    local operation = "Unknown";

    if ( func == 1 )
        operation = "Read Coils";

    else if ( func == 2 )
        operation = "Read Discrete Inputs";

    else if ( func == 3 )
        operation = "Read Holding Registers";

    else if ( func == 4 )
        operation = "Read Input Registers";

    else if ( func == 5 )
        operation = "Write Single Coil";

    else if ( func == 6 )
        operation = "Write Single Register";

    Log::write(
    ModbusRTU::LOG,
    [$ts=network_time(),
     $uid=c$uid,
     $id=c$id,
     $slave=slave,
     $func=func,
     $operation=operation,
     $start_reg=start_reg,
     $quantity=quantity]
    );
}
