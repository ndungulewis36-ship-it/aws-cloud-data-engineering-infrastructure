# Week 04 — Day 03 Lab: CIDR Subnetting & AWS VPC IP Planning

## Part 1: Manual Calculation Exercise
1. Take an AWS VPC CIDR block of `10.0.0.0/16`.
2. Split it into `/24` subnets:
   * **Subnet 1:** `10.0.0.0/24` (Network: `10.0.0.0`, Broadcast: `10.0.0.255`, Usable: `10.0.0.1` – `10.0.0.254`)
   * **Subnet 2:** `10.0.1.0/24` (Network: `10.0.1.0`, Broadcast: `10.0.1.255`, Usable: `10.0.1.1` – `10.0.1.254`)

## Part 2: Running the Automation Script
Use the Python-powered subnet calculator script in `scripts/` to verify custom CIDR blocks and plan your cloud subnets automatically.
