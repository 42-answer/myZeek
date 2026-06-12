event ModbusRTU::modbus_rtu_mask_write_response(
    c: connection,
    slave: count,
    address: count,
    and_mask: count,
    or_mask: count
)
{
    Log::write(
        ModbusRTU::LOG,
        [$ts=network_time(),
         $uid=c$uid,
         $id=c$id,
         $slave=slave,
         $func=22,
         $operation="Mask Write Response",
         $start_reg=address,
         $and_mask=and_mask,
         $or_mask=or_mask]
    );
}
