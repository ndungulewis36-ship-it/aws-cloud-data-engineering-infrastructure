# Week 04 — Day 03: Subnetting, Subnet Masks & CIDR Notation

## 1. What is Subnetting?
Subnetting is the practice of dividing a single large network (like a `/16` or `/24`) into smaller, isolated subnetworks (subnets). 
* **Why Subnet?** 
  * Improves network security and performance by containing broadcast traffic.
  * Allows Cloud Data Engineers to place public-facing web servers in a **Public Subnet** (with an Internet Gateway) while placing databases and backend workers in a **Private Subnet** (isolated from the internet).

---

## 2. Subnet Masks vs. CIDR Notation
Every IP address consists of two parts: the **Network ID** and the **Host ID**. A subnet mask determines where the dividing line sits.

* **Subnet Mask:** A 32-bit number made of consecutive `1`s (representing the network bits) followed by `0`s (representing host bits). 
  * Example: `255.255.255.0` in binary is `11111111.11111111.11111111.00000000` (24 network bits).
* **CIDR (Classless Inter-Domain Routing) Notation:** A shorthand way of writing a subnet mask by counting the number of `1` bits (the prefix length) appended with a slash (`/`).
  * Example: `192.168.1.0/24` means the first 24 bits are fixed for the network, leaving 8 bits for hosts ($2^8 = 256$ total addresses, with 254 usable for devices).

---

## 3. Calculating Usable Host IPs
The formula for calculating total and usable IP addresses in a subnet is based on the number of host bits ($h$):
* **Total IPs:** $2^h$
* **Usable Host IPs:** $2^h - 2$ (We subtract 2 because the **Network Address** is reserved for the network ID itself, and the **Broadcast Address** is reserved for messaging all devices on that subnet).

#### Quick Reference Table for Common Cloud Subnets:
| CIDR Prefix | Subnet Mask | Total IPs | Usable IPs | Typical AWS Use Case |
| :--- | :--- | :--- | :--- | :--- |
| **`/16`** | `255.255.0.0` | 65,536 | 65,534 | Entire AWS VPC CIDR block |
| **`/20`** | `255.255.240.0` | 4,096 | 4,094 | Large regional subnets / EKS clusters |
| **`/24`** | `255.255.255.0` | 256 | 254 | Standard subnet for a tier (Web, App, DB) |
| **`/28`** | `255.255.255.240` | 16 | 14 | Small isolated subnets or NAT gateways |
