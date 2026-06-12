event zeek_init()
{
    local ports: set[port] = { 5027/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUDIAGNOSTICRESPONSE,
        ports
    );

    print "ModbusRTUDiagnosticResponse analyzer registered";
}
