event zeek_init()
{
    local ports: set[port] = { 5030/tcp };

    Analyzer::register_for_ports(
        Analyzer::ANALYZER_SPICY_MODBUSRTUDEVICEIDENTIFICATIONREQUEST,
        ports
    );

    print "ModbusRTUDeviceIdentificationRequest analyzer registered";
}
