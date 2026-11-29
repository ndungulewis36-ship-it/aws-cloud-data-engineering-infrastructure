# Week 04 — Day 05 Lab: Port Scanning, Socket Inspection & SSH Connectivity

## Part 1: Inspecting Local Listening Ports & Active Sockets
Run these commands in your Ubuntu WSL terminal to analyze active network connections and ports:

```bash
# 1. View all listening TCP and UDP sockets along with their program names
sudo ss -tulnp

# 2. Inspect active established connections and remote endpoints
ss -t state established
