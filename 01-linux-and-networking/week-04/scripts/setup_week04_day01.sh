#!/usr/bin/env bash
# ==============================================================================
# Script Name: setup_week04_day01.sh
# Description: Automatically creates directory structure and Day 01 documentation
#              for Week 04 (LAN/WAN, Network Devices & the OSI Model).
# ==============================================================================

set -euo pipefail

echo "[*] Setting up Week 04 Day 01 repository structure..."

# 1. Ensure required directories exist
mkdir -p notes labs scripts labs/outputs

# 2. Create the Notes file
echo "[*] Creating notes/week-04-day-01-networking-basics.md..."
cat << 'EOF' > notes/week-04-day-01-networking-basics.md
# Week 04 — Day 01: LAN/WAN, Network Devices & the OSI Model

## 1. LAN vs. WAN
* **LAN (Local Area Network):** Connects devices within a small physical area (home Wi-Fi, office building, single server rack). High speed, low latency, privately managed.
  * *AWS Cloud Equivalent:* **AWS VPC** or a single Availability Zone.
* **WAN (Wide Area Network):** Connects multiple LANs across vast geographical distances (cities, countries, continents) via leased lines, undersea fiber, or satellites. The internet is the largest public WAN.
  * *AWS Cloud Equivalent:* **AWS Direct Connect** or **VPC Peering** across regions.

---

## 2. Core Network Devices
* **Switch (Layer 2):** Connects devices *within* the same LAN. Forwards frames locally using **MAC addresses** (physical hardware IDs burned into network interfaces).
* **Router (Layer 3):** Connects *different* networks together (e.g., local LAN to ISP WAN). Uses **IP addresses** and routing tables to determine the best path for packets.
* **Firewall (Layers 3–7):** Filters incoming and outgoing traffic based on security rules (IPs, ports, protocols).
  * *AWS Cloud Equivalent:* **Security Groups** (stateful) and **Network ACLs** (stateless).
* **Access Point (AP):** Bridges wireless (Wi-Fi) devices into a wired LAN switch.

---

## 3. The 7-Layer OSI Model
Data moves down from Layer 7 to Layer 1 during transmission (**encapsulation**) and back up from Layer 1 to Layer 7 upon receipt (**decapsulation**).

| Layer | Name | Key Function | Protocols / Hardware | AWS / Data Eng Mapping |
| :--- | :--- | :--- | :--- | :--- |
| **7** | **Application** | End-user network services | `HTTP/S`, `DNS`, `SSH`, `S3 API` | Application Load Balancer (ALB), REST APIs |
| **6** | **Presentation** | Encryption, formatting, compression | `TLS/SSL`, `Gzip`, `Parquet`, `JSON` | SSL/TLS certificates, encrypted S3 data |
| **5** | **Session** | Session setup, maintenance, teardown | Sockets, RPC | Database connection pools, API sessions |
| **4** | **Transport** | Reliable vs. fast delivery & **Ports** | `TCP`, `UDP` (Ports `22`, `443`, `5432`) | Network Load Balancer (NLB), Security Group ports |
| **3** | **Network** | Logical addressing & routing | `IP` (`IPv4`/`IPv6`), `ICMP`, Routers | VPC, Subnets, Route Tables, NAT Gateways |
| **2** | **Data Link** | Local node-to-node frame delivery | `Ethernet`, `MAC`, Switches | Elastic Network Interfaces (ENI) |
| **1** | **Physical** | Raw bit transmission (`0`s and `1`s) | Fiber optics, Cat6 cables, Wi-Fi | AWS physical data center infrastructure |

> **Mnemonic (Layers 1 → 7):** **P**lease **D**o **N**ot **T**hrow **S**ausage **P**izza **A**way.
EOF

# 3. Create the Labs file
echo "[*] Creating labs/week-04-day-01-lab.md..."
cat << 'EOF' > labs/week-04-day-01-lab.md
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
