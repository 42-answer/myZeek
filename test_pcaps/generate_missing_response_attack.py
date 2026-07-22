from scapy.all import *

pkts = []

src = "192.168.1.10"
dst = "192.168.1.20"

sport = 40000
dport = 5020

for i in range(10):

    req = bytes([
        0x0B,
        0x03,
        0x07, 0xD1,
        0x00, 0x01,
        0x00, 0x00
    ])

    syn = IP(src=src,dst=dst)/TCP(
        sport=sport+i,
        dport=dport,
        flags="S",
        seq=100
    )

    synack = IP(src=dst,dst=src)/TCP(
        sport=dport,
        dport=sport+i,
        flags="SA",
        seq=200,
        ack=101
    )

    ack = IP(src=src,dst=dst)/TCP(
        sport=sport+i,
        dport=dport,
        flags="A",
        seq=101,
        ack=201
    )

    reqpkt = (
        IP(src=src,dst=dst)/
        TCP(
            sport=sport+i,
            dport=dport,
            flags="PA",
            seq=101,
            ack=201
        )/
        Raw(req)
    )

    pkts.extend([syn,synack,ack,reqpkt])

    # Only send responses for first 7 requests
    if i < 7:

        resp = bytes([
            0x0B,
            0x03,
            0x02,
            0x31,
            0x11,
            0x00,
            0x00
        ])

        resppkt = (
            IP(src=dst,dst=src)/
            TCP(
                sport=dport,
                dport=sport+i,
                flags="PA",
                seq=201,
                ack=109
            )/
            Raw(resp)
        )

        pkts.append(resppkt)

wrpcap("missing_response_attack.pcap", pkts)

print("Created missing_response_attack.pcap")
