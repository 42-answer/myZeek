event zeek_init()
{
    local ports: set[port] = { 5033/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUFIFORESPONSE,
        ports
    );

    print "ModbusRTUFIFOResponse analyzer registered";
}
