# Week 04 — Day 02: TCP/IP, IPv4/IPv6 & Public vs. Private IP Addresses

## 1. IPv4 vs. IPv6 Addressing
* **IPv4 (Internet Protocol version 4):** 
  * 32-bit numerical address written as four 8-bit octets separated by dots (e.g., `192.168.1.10`).
  * Total capacity: $\approx 4.3$ billion unique addresses. Because this is far fewer than the number of connected devices today, **NAT (Network Address Translation)** and private IP reuse are required.
* **IPv6 (Internet Protocol version 6):**
  * 128-bit alphanumeric address written as eight groups of four hexadecimal digits separated by colons (e.g., `2001:db8::ff00:42:8329`).
  * Total capacity: $3.4 \times 10^{38}$ addresses—virtually limitless, eliminating the need for NAT. Modern cloud environments (including AWS VPCs) fully support dual-stack (IPv4 + IPv6) architectures.

---

## 2. Public vs. Private IP Addresses
* **Public IP Addresses:**
  * Routable directly across the public internet. Assigned by your Internet Service Provider (ISP) or cloud provider (AWS Elastic IPs).
  * Used by web servers, API gateways, and public-facing endpoints so clients worldwide can reach them.
* **Private IP Addresses:**
  * Non-routable across the public internet. Used for internal communication inside a home network, corporate LAN, or **AWS VPC**.
  * Reserved Private Ranges (defined by RFC 1918):
    * **Class A:** `10.0.0.0` to `10.255.255.255` (Supports massive enterprise networks / large AWS VPCs like `/16`)
    * **Class B:** `172.16.0.0` to `172.31.255.255`
    * **Class C:** `192.168.0.0` to `192.168.255.255` (Common for home routers and small local subnets)

---

## 3. How NAT (Network Address Translation) Connects Private to Public
In your home network or a private AWS subnet:
1. Your laptop has a private IP (e.g., `192.168.1.50`).
2. When you request data from an external server (like `google.com`), your router or an **AWS NAT Gateway** intercepts the packet.
3. It replaces your private source IP with its own **Public IP** and tracks the session in a translation table.
4. When the response returns from the internet, the NAT device looks up the table, swaps the public IP back to your private local IP, and delivers the packet to your laptop.
