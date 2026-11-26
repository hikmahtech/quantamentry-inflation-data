#!/usr/bin/env bash
# Refresh data/*.csv from quantamentry.com. A file is replaced only when the
# download is a real table: HTTP 200, the expected header, and at least the
# header row. A failed or odd download leaves yesterday's file in place, so an
# outage on the site never empties or corrupts the dataset.
set -euo pipefail

BASE="https://www.quantamentry.com/screens"
SCREENS="highest-inflation lowest-inflation deflation double-digit-inflation inflation-rising inflation-falling inflation-since-2020 hyperinflation hyperinflation-watchlist"

mkdir -p data
failed=0
for screen in $SCREENS; do
  tmp="$(mktemp)"
  code="$(curl -sS -o "$tmp" -w '%{http_code}' --max-time 60 \
    -A 'quantamentry-inflation-data (github action)' "$BASE/$screen.csv" || echo 000)"
  if [ "$code" = "200" ] && head -1 "$tmp" | grep -q '^rank,country,iso3,'; then
    # The site sends CRLF line ends (RFC 4180); keep them, so the file is byte-identical.
    mv "$tmp" "data/$screen.csv"
    echo "ok   $screen ($(($(wc -l < "data/$screen.csv") - 1)) rows)"
  else
    rm -f "$tmp"
    echo "keep $screen (HTTP $code, not a table)"
    failed=$((failed + 1))
  fi
done

# Fail the run only when nothing could be fetched: that is an outage worth seeing.
[ "$failed" -lt 9 ]
