#!/usr/bin/env bash
set -euo pipefail

archive=$1
chapter=$(tar -tzf "$archive" | awk -F/ '$NF == "qualification.html" { print }')
test -n "$chapter"
rendered=$(tar -xOzf "$archive" -- "$chapter")
grep -Fq 'This chapter checks the Tomato Bazel mdBook conventions.' <<< "$rendered"
