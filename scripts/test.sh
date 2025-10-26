#!/bin/bash

# Run package tests
# Run this to execute all tests

echo "Running tests..."
if swift test; then
    echo "✅ All tests passed"
else
    echo "❌ Tests failed"
    exit 1
fi
