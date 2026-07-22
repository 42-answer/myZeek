from scapy.all import *

src = "192.168.1.10"
dst = "192.168.1.20"

sport = 40000
dport = 5020

pkts = []

# TCP Handshake
syn = IP(src=src,dst=dst)/TCP(
    sport=sport,
    dport=dport,
    flags="S",
    seq=100
)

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

pkts.extend([syn, synack, ack])

# Request:
# 0B 03 07 D1 00 01 CRC CRC

request = bytes([
    0x0B,
    0x03,
    0x07, 0xD1,
    0x00, 0x01,
    0x00, 0x00
])

req_pkt = (
    IP(src=src,dst=dst)/
    TCP(
        sport=sport,
        dport=dport,
        flags="PA",
        seq=101,
        ack=201
    )/
    Raw(request)
)

pkts.append(req_pkt)

# Response:
# 0B 03 02 31 11 CRC CRC

response = bytes([
    0x0B,
    0x03,
    0x02,
    0x31,
    0x11,
    0x00,
    0x00
])

resp_pkt = (
    IP(src=dst,dst=src)/
    TCP(
        sport=dport,
        dport=sport,
        flags="PA",
        seq=201,
        ack=109
    )/
    Raw(response)
)

pkts.append(resp_pkt)

wrpcap("modbus_request_response.pcap", pkts)

print("Created modbus_request_response.pcap")
