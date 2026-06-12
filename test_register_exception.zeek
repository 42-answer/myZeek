event zeek_init()
{
    local ports: set[port] = { 5022/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUEXCEPTION,
        ports
    );

    print "ModbusRTUException analyzer registered";
}
