from scapy.all import *

pkts = []

# FC8 request
pkts.append(
    Ether()/
    IP(src="10.0.0.1", dst="10.0.0.2")/
    TCP(sport=12350, dport=5026)/
    Raw(bytes.fromhex(
        "01 08 00 00 00 00 00 00"
    ))
)

# FC8 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12351, dport=5027)/
    Raw(bytes.fromhex(
        "01 08 00 00 00 00 00 00"
    ))
)

wrpcap("modbus_rtu_diagnostic.pcap", pkts)

print("Created modbus_rtu_diagnostic.pcap")
