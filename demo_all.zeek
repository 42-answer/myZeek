event ModbusRTU::modbus_rtu_frame(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity: count
)
{
    print fmt(
        "[REQUEST] slave=%d func=%d start=%d quantity=%d",
        slave,
        func,
        start_reg,
        quantity
    );
}

event ModbusRTU::modbus_rtu_register_response(
    c: connection,
    slave: count,
    func: count,
    regs: vector of count
)
{
    print fmt(
        "[REGISTER RESPONSE] slave=%d func=%d registers=%s",
        slave,
        func,
        regs
    );
}

event ModbusRTU::modbus_rtu_write_response(
    c: connection,
    slave: count,
    func: count,
    start_reg: count,
    quantity_or_value: count
)
{
    print fmt(
        "[WRITE RESPONSE] slave=%d func=%d start=%d value_or_quantity=%d",
        slave,
        func,
        start_reg,
        quantity_or_value
    );
}

event ModbusRTU::modbus_rtu_exception(
    c: connection,
    slave: count,
    func: count,
    code: count
)
{
    print fmt(
        "[EXCEPTION] slave=%d func=%d code=%d",
        slave,
        func,
        code
    );
}

event ModbusRTU::modbus_rtu_diagnostic_request(
    c: connection,
    slave: count,
    subfunction: count,
    data: count
)
{
    print fmt(
        "[DIAGNOSTIC REQUEST] slave=%d subfunction=%d data=%d",
        slave,
        subfunction,
        data
    );
}

event ModbusRTU::modbus_rtu_diagnostic_response(
    c: connection,
    slave: count,
    subfunction: count,
    data: count
)
{
    print fmt(
        "[DIAGNOSTIC RESPONSE] slave=%d subfunction=%d data=%d",
        slave,
        subfunction,
        data
    );
}

event ModbusRTU::modbus_rtu_mask_write_request(
    c: connection,
    slave: count,
    address: count,
    and_mask: count,
    or_mask: count
)
{
    print fmt(
        "[MASK WRITE REQUEST] slave=%d address=%d and=%d or=%d",
        slave,
        address,
        and_mask,
        or_mask
    );
}

event ModbusRTU::modbus_rtu_mask_write_response(
    c: connection,
    slave: count,
    address: count,
    and_mask: count,
    or_mask: count
)
{
    print fmt(
        "[MASK WRITE RESPONSE] slave=%d address=%d and=%d or=%d",
        slave,
        address,
        and_mask,
        or_mask
    );
}

event ModbusRTU::modbus_rtu_fifo_request(
    c: connection,
    slave: count,
    pointer_address: count
)
{
    print fmt(
        "[FIFO REQUEST] slave=%d pointer=%d",
        slave,
        pointer_address
    );
}

event ModbusRTU::modbus_rtu_fifo_response(
    c: connection,
    slave: count,
    byte_count: count,
    fifo_count: count
)
{
    print fmt(
        "[FIFO RESPONSE] slave=%d byte_count=%d fifo_count=%d",
        slave,
        byte_count,
        fifo_count
    );
}
