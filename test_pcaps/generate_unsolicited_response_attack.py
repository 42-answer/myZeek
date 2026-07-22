from scapy.all import *

pkts = []

src = "192.168.1.10"
dst = "192.168.1.20"

sport = 40000
dport = 5020

# One request

request = bytes([
    0x0B,
    0x03,
    0x07, 0xD1,
    0x00, 0x01,
    0x00, 0x00
])

# Three responses

response = bytes([
    0x0B,
    0x03,
    0x02,
    0x31,
    0x11,
    0x00,
    0x00
])

# Connection 1 (request)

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

reqpkt = (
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

pkts.extend([syn,synack,ack,reqpkt])

# Three response-only connections

for i in range(3):

    sp = 50000 + i

    syn = IP(src=dst,dst=src)/TCP(
        sport=dport,
        dport=sp,
        flags="S",
        seq=100
    )

    synack = IP(src=src,dst=dst)/TCP(
        sport=sp,
        dport=dport,
        flags="SA",
        seq=200,
        ack=101
    )

    ack = IP(src=dst,dst=src)/TCP(
        sport=dport,
        dport=sp,
        flags="A",
        seq=101,
        ack=201
    )

    resp = (
        IP(src=dst,dst=src)/
        TCP(
            sport=dport,
            dport=sp,
            flags="PA",
            seq=101,
            ack=201
        )/
        Raw(response)
    )

    pkts.extend([syn,synack,ack,resp])

wrpcap(
    "unsolicited_response_attack.pcap",
    pkts
)

print("Created unsolicited_response_attack.pcap")
