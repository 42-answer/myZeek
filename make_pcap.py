from scapy.all import *

payload = bytes.fromhex(
    "01 03 00 64 00 02 C5 D5"
)

pkt = (
    IP(src="10.0.0.1", dst="10.0.0.2")
    / TCP(sport=12345, dport=5020)
    / Raw(payload)
)

wrpcap("modbus_rtu_test.pcap", [pkt])
