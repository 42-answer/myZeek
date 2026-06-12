from scapy.all import *

pkts = []

# FC1 Read Coils
pkts.append(
    Ether()/
    IP(src="10.0.0.1",dst="10.0.0.2")/
    TCP(sport=12345,dport=5020)/
    Raw(bytes.fromhex("01 01 00 64 00 02 00 00"))
)

# FC2 Read Discrete Inputs
pkts.append(
    Ether()/
    IP(src="10.0.0.1",dst="10.0.0.2")/
    TCP(sport=12346,dport=5020)/
    Raw(bytes.fromhex("01 02 00 64 00 02 00 00"))
)

# FC3 Read Holding Registers
pkts.append(
    Ether()/
    IP(src="10.0.0.1",dst="10.0.0.2")/
    TCP(sport=12347,dport=5020)/
    Raw(bytes.fromhex("01 03 00 64 00 02 00 00"))
)

# FC4 Read Input Registers
pkts.append(
    Ether()/
    IP(src="10.0.0.1",dst="10.0.0.2")/
    TCP(sport=12348,dport=5020)/
    Raw(bytes.fromhex("01 04 00 64 00 02 00 00"))
)

# FC5 Write Single Coil
pkts.append(
    Ether()/
    IP(src="10.0.0.1",dst="10.0.0.2")/
    TCP(sport=12349,dport=5020)/
    Raw(bytes.fromhex("01 05 00 64 FF 00 00 00"))
)

# FC6 Write Single Register
pkts.append(
    Ether()/
    IP(src="10.0.0.1",dst="10.0.0.2")/
    TCP(sport=12350,dport=5020)/
    Raw(bytes.fromhex("01 06 00 64 12 34 00 00"))
)

wrpcap("modbus_rtu_all_requests.pcap", pkts)

print("Created modbus_rtu_all_requests.pcap")
