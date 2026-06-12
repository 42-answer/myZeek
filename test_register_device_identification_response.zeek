event zeek_init()
{
    local ports: set[port] = { 5031/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUDEVICEIDENTIFICATIONRESPONSE,
        ports
    );

    print "ModbusRTUDeviceIdentificationResponse analyzer registered";
}
