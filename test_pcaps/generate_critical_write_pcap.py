from scapy.all import *

src="192.168.1.10"
dst="192.168.1.20"

sport=40000
dport=5020

# FC16 Write Multiple Registers
# Start Register = 0x07EC
# Quantity = 1
# Value = 0x0006

payload = bytes([
    0x0B,       # Slave ID

    0x10,       # FC16

    0x07, 0xEC, # Start Register

    0x00, 0x01, # Quantity

    0x02,       # Byte Count

    0x00, 0x06, # Register Value

    0x00, 0x00  # Dummy CRC
])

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

data = IP(src=src,dst=dst)/TCP(
    sport=sport,
    dport=dport,
    flags="PA",
    seq=101,
    ack=201
)/Raw(payload)

wrpcap(
    "critical_write_test.pcap",
    [syn, synack, ack, data]
)

print("critical_write_test.pcap created")
