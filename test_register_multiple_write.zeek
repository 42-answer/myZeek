event zeek_init()
{
    local ports: set[port] = { 5020/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUMULTIPLEWRITE,
        ports
    );

    print "ModbusRTUMultipleWrite analyzer registered";
}
