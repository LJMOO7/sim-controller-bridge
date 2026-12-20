#!/bin/bash
# Runs the Windows bridge's shared-logic tests on this machine with Mono.
# Usage: windows/test.sh [--sim]
#   --sim  also drives a robot simulator that's already running (./gradlew simulateJava)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$HERE/build/tests"
mkdir -p "$OUT"
# Mono's csc where it has one (macOS); otherwise mcs (Ubuntu's mono-devel), which spells the language version differently.
if command -v csc >/dev/null; then CSC=(csc -langversion:7.3); else CSC=(mcs -langversion:latest); fi
"${CSC[@]}" -nologo -out:"$OUT/CoreTests.exe" \
  -r:System.Web.Extensions.dll -r:System.Net.Http.dll \
  "$HERE/src/Core.cs" "$HERE/tests/CoreTests.cs" "$HERE/tests/FakeSimServer.cs" "$HERE/tests/SimTests.cs"
mono "$OUT/CoreTests.exe" "$@"
