#!/bin/sh
# Test stand-in for the real Lean check (stage 1A): passes a proof that carries the test marker.
if grep -q "eureka-test-pass" "$1"; then
  echo '{"passed": true, "side": "true", "log": "test marker found (stand-in for Lean + Comparator)"}'
else
  echo '{"passed": false, "side": "true", "log": "test marker missing (stand-in for Lean + Comparator)"}'
fi
