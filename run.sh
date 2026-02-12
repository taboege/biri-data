#!/usr/bin/env bash

testfile="$1"
outfile="$(basename -s.txt "$testfile")"

mkdir -p saturation
cat "$testfile" | while read G
do timeout --foreground 10m M2 --script saturation.m2 "$G" || echo "timeout"
done | tee "saturation/$outfile.log"

mkdir -p elimination
cat "$testfile" | while read G
do timeout --foreground 10m M2 --script elimination.m2 "$G" || echo "timeout"
done | tee "elimination/$outfile.log"
