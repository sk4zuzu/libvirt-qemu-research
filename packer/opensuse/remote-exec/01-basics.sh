#!/usr/bin/env bash

set -o errexit -o nounset -o pipefail
set -x

zypper --non-interactive clean --all

zypper --non-interactive --gpg-auto-import-keys addrepo \
    "https://cdn.opensuse.org/distribution/${DISTRO,,}/$VERSION/repo/oss/" repo-oss

zypper --non-interactive --gpg-auto-import-keys addrepo \
    "https://cdn.opensuse.org/distribution/${DISTRO,,}/$VERSION/repo/non-oss/" repo-non-oss

zypper --non-interactive -vvv --gpg-auto-import-keys refresh

zypper --non-interactive install -y \
    gawk \
    htop \
    iftop iproute2 \
    jq \
    make mc \
    net-tools netcat nethogs nmap \
    pv \
    socat \
    vim

zypper --non-interactive install -y \
    driverctl \
    libhugetlbfs \
    numactl

sync
