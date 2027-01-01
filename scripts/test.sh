#!/bin/bash

# Run package tests
# Run this to execute all tests

echo "Running release script tests..."
for test_script in Tests/ReleaseScriptTests/*_test.sh; do
    if ! bash "$test_script"; then
        echo "❌ $test_script failed"
        exit 1
    fi
done

echo "Running tests..."
if swift test; then
    echo "✅ All tests passed"
else
    echo "❌ Tests failed"
    exit 1
fi
