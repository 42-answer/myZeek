from scapy.all import *

pkts = []

# FC15 : Write Multiple Coils
pkts.append(
    Ether()/
    IP(src="10.0.0.1", dst="10.0.0.2")/
    TCP(sport=12345, dport=5023)/
    Raw(bytes.fromhex(
        "01 0F 00 13 00 0A 02 CD 01 00 00"
    ))
)

# FC16 : Write Multiple Registers
pkts.append(
    Ether()/
    IP(src="10.0.0.1", dst="10.0.0.2")/
    TCP(sport=12346, dport=5023)/
    Raw(bytes.fromhex(
        "01 10 00 01 00 02 04 00 0A 01 02 00 00"
    ))
)

wrpcap("modbus_rtu_multiple_write.pcap", pkts)

print("Created modbus_rtu_multiple_write.pcap")
