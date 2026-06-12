event zeek_init()
{
    local ports: set[port] = { 5026/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUDIAGNOSTICREQUEST,
        ports
    );

    print "ModbusRTUDiagnosticRequest analyzer registered";
}
