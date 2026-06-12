event zeek_init()
{
    local ports: set[port] = { 5025/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUWRITERESPONSE,
        ports
    );

    print "ModbusRTUWriteResponse analyzer registered";
}
