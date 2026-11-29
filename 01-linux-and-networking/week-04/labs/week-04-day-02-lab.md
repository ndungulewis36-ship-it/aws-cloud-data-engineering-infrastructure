# Week 04 — Day 02 Lab: IP Inspection & Routing Verification

## Part 1: Inspecting Local and WSL IP Assignments
Run these commands in your Ubuntu WSL terminal to inspect your network interfaces and routing tables:

```bash
# 1. View all network interfaces and assigned IP addresses (IPv4 & IPv6)
ip addr show

# 2. Inspect the local routing table and default gateway
ip route show

# 3. Check what public IP address your connection presents to the internet
curl ifconfig.me
