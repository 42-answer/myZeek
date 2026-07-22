from scapy.all import *

src="192.168.1.10"
dst="192.168.1.20"

sport=40000
dport=5020

payload = bytes([
    0x01,
    0x10,
    0x00,0x64,
    0x00,0x02,
    0x04,
    0x12,0x34,
    0x56,0x78,
    0x00,0x00
])

syn = IP(src=src,dst=dst)/TCP(sport=sport,dport=dport,flags="S",seq=100)

synack = IP(src=dst,dst=src)/TCP(
    sport=dport,
    dport=sport,
    flags="SA",
    seq=200,
    ack=101
)

ack = IP(src=src,dst=dst)/TCP(
    sport=sport,
    dport=dport,
    flags="A",
    seq=101,
    ack=201
)

data = IP(src=src,dst=dst)/TCP(
    sport=sport,
    dport=dport,
    flags="PA",
    seq=101,
    ack=201
)/Raw(payload)

wrpcap(
    "modbus_write_request.pcap",
    [syn,synack,ack,data]
)

print("PCAP created")
