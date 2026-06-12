from scapy.all import *

pkts = []

# FC24 request
pkts.append(
    Ether()/
    IP(src="10.0.0.1", dst="10.0.0.2")/
    TCP(sport=12370, dport=5032, flags="PA")/
    Raw(bytes.fromhex(
        "01 18 00 05 00 00"
    ))
)

# FC24 response
pkts.append(
    Ether()/
    IP(src="10.0.0.2", dst="10.0.0.1")/
    TCP(sport=12371, dport=5033, flags="PA")/
    Raw(bytes.fromhex(
        "01 18"
        "00 08"
        "00 03"
        "00 11"
        "00 22"
        "00 33"
        "00 00"
    ))
)

wrpcap("modbus_rtu_fifo.pcap", pkts)

print("Created modbus_rtu_fifo.pcap")
