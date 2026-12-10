#!/usr/bin/env bash
version=$(curl -sX GET "https://pkgs.alpinelinux.org/packages?name=postgresql18-client&branch=v3.25&arch" | grep -oP '(?<=aria-label="Package version">)[^<]*' 2>/dev/null | head -1)
version="${version%%_*}"
version="${version%%-*}"
printf "%s" "${version}"
