# Week 04 — Day 01 Lab: Local Interface Inspection & Packet Tracer LAN

## Part 1: Linux / WSL Network Inspection Commands
Run these commands in Ubuntu WSL to inspect Layer 2 (MAC) and Layer 3 (IP/Routing) configurations on your host machine:

```bash
# 1. Inspect Layer 2 network interfaces and MAC addresses (link/ether)
ip link show

# 2. Inspect Layer 3 IPv4/IPv6 addresses assigned to interfaces
ip addr show

# 3. View the local routing table (default gateway)
ip route show

# 4. Test Layer 3 ICMP reachability to an external host
ping -c 4 8.8.8.8
