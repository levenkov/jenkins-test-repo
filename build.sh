#!/bin/bash

# Read parameters
SHOULD_FAIL="${SHOULD_FAIL:-false}"
CI_RELATED_FAIL="${CI_RELATED_FAIL:-false}"

echo "Running build with parameters:"
echo "SHOULD_FAIL: $SHOULD_FAIL"
echo "CI_RELATED_FAIL: $CI_RELATED_FAIL"

if [ "$SHOULD_FAIL" = "false" ]; then
    echo "Build completed successfully"
    exit 0
else
    if [ "$CI_RELATED_FAIL" = "false" ]; then
        echo "Build error"
    else
        echo "CI infrastructure fail"
    fi
    exit 1
fi