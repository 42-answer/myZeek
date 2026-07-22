from scapy.all import *

pkts = []

src = "192.168.1.10"
dst = "192.168.1.20"

sport = 40000
dport = 5020

seq = 100
ack = 200

# TCP handshake
pkts.append(
    IP(src=src,dst=dst)/
    TCP(sport=sport,dport=dport,flags="S",seq=seq)
)

pkts.append(
    IP(src=dst,dst=src)/
    TCP(sport=dport,dport=sport,flags="SA",seq=ack,ack=seq+1)
)

pkts.append(
    IP(src=src,dst=dst)/
    TCP(sport=sport,dport=dport,flags="A",seq=seq+1,ack=ack+1)
)

current_seq = seq + 1

for i in range(100):

    payload = bytes([
        0x0B,       # slave
        0x03,       # FC03 Read Holding Registers

        0x07, 0xD1, # register

        0x00, 0x01, # quantity

        0x00, 0x00  # dummy CRC
    ])

    pkt = (
        IP(src=src,dst=dst)/
        TCP(
            sport=sport,
            dport=dport,
            flags="PA",
            seq=current_seq,
            ack=ack+1
        )/
        Raw(payload)
    )

    pkts.append(pkt)

    current_seq += len(payload)

wrpcap("modbus_flood_attack.pcap", pkts)

print("Created modbus_flood_attack.pcap")
