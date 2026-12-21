#!/bin/sh
set -eu

apt-get update
apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    coreutils \
    curl \
    findutils \
    git \
    openssh-client \
    tar \
    unzip \
    xz-utils
rm -rf /var/lib/apt/lists/*