#!/usr/bin/env bash
# Resolves the latest stable Argo CD release via the releases/latest redirect
# (avoids api.github.com, which is heavily rate-limited from CI runner IPs and
# previously produced a bogus "null" version tag)
version=$(curl -sI -X GET "https://github.com/argoproj/argo-cd/releases/latest" | grep -i "^location:" | sed "s|.*/tag/||" | tr -d "\r\n ")
version="${version#*v}"
version="${version#*release-}"
printf "%s" "${version}"
