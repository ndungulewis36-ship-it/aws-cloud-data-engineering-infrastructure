# Week 04 — Day 04: DNS, DHCP & Domain Name Resolution

## 1. DNS (Domain Name System)
The Domain Name System is the "phonebook of the Internet," translating human-readable domain names (e.g., `github.com`) into machine-readable IP addresses.

### The 4 Main DNS Server Components
1. **DNS Recursor (Resolver):** Acts as a librarian taking requests from client applications (like your web browser) and tracking down the IP address by querying downstream servers.
2. **Root Nameserver (`.`):** The first step in translation, serving as an index that points to specific Top-Level Domain (TLD) servers.
3. **TLD Nameserver (`.com`, `.org`, `.net`):** Hosts the last portion of a hostname and directs queries to the specific domain's authoritative nameserver.
4. **Authoritative Nameserver:** The final source of truth that holds the actual DNS records (such as `A`, `CNAME`, `TXT`) and returns the exact IP address.

### Common DNS Record Types
* **`A` Record:** Maps a domain name to an IPv4 address.
* **`AAAA` Record:** Maps a domain name to an IPv6 address.
* **`CNAME` (Canonical Name):** Maps an alias domain to a true (canonical) domain name.
* **`MX` Record:** Directs mail traffic to a mail server.

---

## 2. DHCP (Dynamic Host Configuration Protocol)
DHCP automates the assignment of IP addresses and network configuration parameters to devices on a network, preventing manual IP conflicts.

### The DORA Process (How DHCP Works)
1. **Discover:** A new device broadcasts a request looking for a DHCP server.
2. **Offer:** DHCP servers respond with an IP address offer.
3. **Request:** The client selects an offer and requests that specific IP address.
4. **Acknowledge:** The DHCP server confirms the lease, finalizing the IP assignment along with the subnet mask, default gateway, and DNS servers.
