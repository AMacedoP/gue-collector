#!/usr/bin/env bash

set -euo pipefail

NETWORK=collector
CIDR=172.28.0.0/24
IP=172.28.0.150
NAME=tshark
IMAGE=ghcr.io/amacedop/gue-collector:local

docker stop tshark ||true
docker rm tshark || true

docker run --rm -d --network "${NETWORK}" --ip "${IP}" --name "${NAME}" --privileged "${IMAGE}"
