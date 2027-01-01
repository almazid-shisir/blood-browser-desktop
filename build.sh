#!/bin/sh
# Build glue only: every line of application code in this repo is Blood.
# Builds the engine and the desktop shell, runs the desktop test suite and
# headless smoke checks. Stops at the first failure.
set -eu

if [ -n "${BLOOD:-}" ]; then
    B=$BLOOD
elif [ -x "$HOME/.blood/toolchains/v0.0.21/blood" ]; then
    B=$HOME/.blood/toolchains/v0.0.21/blood
elif command -v blood >/dev/null 2>&1; then
    B=blood
    BLOOD_TOOLCHAIN=0.0.21
    export BLOOD_TOOLCHAIN
else
    echo "blood not found: install Blood 0.0.21 (see README)" >&2
    exit 1
fi

"$B" --version
"$B" pkg fetch
"$B" test desktop
"$B" build app.main -o blood-browser
"$B" build desktop.main -o blood-browser-desktop

./blood-browser text --html '<h1>Engine ok</h1><p>Paragraph</p>'
./blood-browser markdown --html '<h1>Engine ok</h1><p>Paragraph</p>'
./blood-browser screenshot --viewport 640x360 --html '<h1>Engine ok</h1>' -o /tmp/bb-desktop-smoke.png
test -s /tmp/bb-desktop-smoke.png
./blood-browser pdf --html '<h1>Engine ok</h1>' -o /tmp/bb-desktop-smoke.pdf
test -s /tmp/bb-desktop-smoke.pdf
./blood-browser-desktop --check-engine
./blood-browser-desktop --headless-load https://example.com
echo "BUILD AND HEADLESS CHECKS OK"
