from scapy.all import *

pkts = []

# FC1 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12341, dport=5021)/
    Raw(bytes.fromhex(
        "01 01 01 AA 00 00"
    ))
)

# FC2 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12342, dport=5021)/
    Raw(bytes.fromhex(
        "01 02 01 55 00 00"
    ))
)

# FC3 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12343, dport=5021)/
    Raw(bytes.fromhex(
        "01 03 04 00 11 00 22 00 00"
    ))
)

# FC4 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12344, dport=5021)/
    Raw(bytes.fromhex(
        "01 04 04 00 33 00 44 00 00"
    ))
)

wrpcap("modbus_rtu_responses.pcap", pkts)

print("Created modbus_rtu_responses.pcap")
