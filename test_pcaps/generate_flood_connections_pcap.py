from scapy.all import *

pkts = []

src = "192.168.1.10"
dst = "192.168.1.20"

for i in range(100):

    sport = 40000 + i

    payload = bytes([
        0x0B,       # slave
        0x03,       # FC03

        0x07, 0xD1, # register

        0x00, 0x01, # quantity

        0x00, 0x00  # dummy crc
    ])

    syn = IP(src=src,dst=dst)/TCP(
        sport=sport,
        dport=5020,
        flags="S",
        seq=100
    )

    synack = IP(src=dst,dst=src)/TCP(
        sport=5020,
        dport=sport,
        flags="SA",
        seq=200,
        ack=101
    )

    ack = IP(src=src,dst=dst)/TCP(
        sport=sport,
        dport=5020,
        flags="A",
        seq=101,
        ack=201
    )

    data = IP(src=src,dst=dst)/TCP(
        sport=sport,
        dport=5020,
        flags="PA",
        seq=101,
        ack=201
    )/Raw(payload)

    pkts.extend([syn, synack, ack, data])

wrpcap("modbus_flood_connections.pcap", pkts)

print("Created modbus_flood_connections.pcap")
