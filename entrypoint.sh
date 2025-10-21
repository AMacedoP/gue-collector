#!/usr/bin/env bash

set -euo pipefail
set -x

# Configure FOU
ip fou add port 3060 gue
ip link add name gue type ipip local 172.28.0.150 ttl 50 encap gue encap-sport 3060 encap-dport 3060
ip link set gue up

tshark -i gue
