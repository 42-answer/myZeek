from scapy.all import *

pkts = []

# FC5 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12345, dport=5025)/
    Raw(bytes.fromhex(
        "01 05 00 AC FF 00 00 00"
    ))
)

# FC6 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12346, dport=5025)/
    Raw(bytes.fromhex(
        "01 06 00 01 00 03 00 00"
    ))
)

# FC15 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12347, dport=5025)/
    Raw(bytes.fromhex(
        "01 0F 00 13 00 0A 00 00"
    ))
)

# FC16 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12348, dport=5025)/
    Raw(bytes.fromhex(
        "01 10 00 01 00 02 00 00"
    ))
)

wrpcap("modbus_rtu_write_response.pcap", pkts)

print("Created modbus_rtu_write_response.pcap")
