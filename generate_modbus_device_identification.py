from scapy.all import *

pkts = []

# FC43 request
pkts.append(
    Ether()/
    IP(src="10.0.0.1", dst="10.0.0.2")/
    TCP(sport=12360, dport=5030, flags="PA")/
    Raw(bytes.fromhex(
        "01 2B 0E 01 00 00 00"
    ))
)

# FC43 response
# FC43 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=5031, dport=12361, flags="PA")/
    Raw(bytes.fromhex(
        "01 2B 0E 01 01 00 00 03"
        "00 07 53 69 65 6D 65 6E 73"
        "01 07 53 37 2D 31 32 30 30"
        "02 03 34 2E 35"
        "00 00"
    ))
)

wrpcap("modbus_rtu_device_identification.pcap", pkts)

print("Created modbus_rtu_device_identification.pcap")
