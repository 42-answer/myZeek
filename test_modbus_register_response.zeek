event ModbusRTU::modbus_rtu_register_response(
    c: connection,
    slave: count,
    func: count,
    regs: vector of count
)
{
    local operation = "Register Response";

    if ( func == 3 )
        operation = "Read Holding Registers Response";

    else if ( func == 4 )
        operation = "Read Input Registers Response";

    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=func,
         $operation=operation,
         $quantity=|regs|,
         $registers=regs]
    );
}
