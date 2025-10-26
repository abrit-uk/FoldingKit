#!/bin/bash

# Auto-format Swift code

if which swiftformat >/dev/null; then
    swiftformat Sources Tests FoldingKit
else
    echo "⚠️  SwiftFormat not installed: brew install swiftformat"
    exit 1
fi
