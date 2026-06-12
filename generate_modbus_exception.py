from scapy.all import *

pkts = []

funcs = [0x81,0x82,0x83,0x84,0x85,0x86]

for i,f in enumerate(funcs):
    pkt = (
        Ether()
        /IP(src="10.0.0.2",dst="10.0.0.1")
        /TCP(sport=12340+i,dport=5022)
        /Raw(bytes([1,f,2,0,0]))
    )
    pkts.append(pkt)

wrpcap("modbus_rtu_exception.pcap", pkts)

print("Created modbus_rtu_exception.pcap")
