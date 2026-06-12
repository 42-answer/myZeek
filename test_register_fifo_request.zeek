event zeek_init()
{
    local ports: set[port] = { 5032/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUFIFOREQUEST,
        ports
    );

    print "ModbusRTUFIFORequest analyzer registered";
}
