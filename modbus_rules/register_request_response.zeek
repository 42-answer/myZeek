event zeek_init()
{
    local ports: set[port] = { 5020/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTU,
        ports
    );

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTURESPONSE,
        ports
    );

    print "Request and Response analyzers registered";
}
