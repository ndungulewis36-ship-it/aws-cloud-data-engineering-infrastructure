# Week 04 — Day 04 Lab: DNS Querying & Network Resolution

## Part 1: Querying DNS Records with Linux Tools
Run these commands in your Ubuntu WSL terminal to inspect domain resolution:

```bash
# 1. Basic IP lookup for a domain
nslookup google.com

# 2. Detailed DNS record lookup (MX, NS, TXT)
dig cloudflare.com ANY

# 3. Trace the full DNS resolution path from root servers down to authoritative servers
dig +trace github.com
