#!/bin/bash

# Check code quality

echo "🔍 Running SwiftLint..."

if which swiftlint >/dev/null; then
    swiftlint
else
    echo "⚠️  SwiftLint not installed. Install with:"
    echo "   brew install swiftlint"
    echo "   or"
    echo "   mint install realm/SwiftLint"
    exit 1
fi

echo "✅ Linting complete!"
