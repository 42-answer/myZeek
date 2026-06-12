event zeek_init()
{
    local ports: set[port] = { 5024/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUREGISTERRESPONSE,
        ports
    );

    print "ModbusRTURegisterResponse analyzer registered";
}
