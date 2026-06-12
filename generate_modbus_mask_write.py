from scapy.all import *

pkts = []

# Request
pkts.append(
    Ether()/
    IP(src="10.0.0.1", dst="10.0.0.2")/
    TCP(sport=12352, dport=5028)/
    Raw(bytes.fromhex(
        "01 16 00 04 F2 FF 00 25 00 00"
    ))
)

# Response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12353, dport=5029)/
    Raw(bytes.fromhex(
        "01 16 00 04 F2 FF 00 25 00 00"
    ))
)

wrpcap("modbus_rtu_mask_write.pcap", pkts)

print("Created modbus_rtu_mask_write.pcap")
