event zeek_init()
{
    local ports: set[port] = { 5029/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUMASKWRITERESPONSE,
        ports
    );

    print "ModbusRTUMaskWriteResponse analyzer registered";
}
