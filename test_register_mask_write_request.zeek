event zeek_init()
{
    local ports: set[port] = { 5028/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUMASKWRITEREQUEST,
        ports
    );

    print "ModbusRTUMaskWriteRequest analyzer registered";
}
