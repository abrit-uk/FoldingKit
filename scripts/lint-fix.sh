#!/bin/bash

# Auto-fix linting issues

if which swiftlint >/dev/null; then
    swiftlint --fix --format Sources Tests FoldingKit
    swiftlint Sources Tests FoldingKit
else
    echo "⚠️  SwiftLint not installed: make install"
    exit 1
fi
