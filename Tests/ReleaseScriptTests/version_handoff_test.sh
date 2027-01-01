#!/usr/bin/env bash
#
# Tests for the version/build handoff between scripts/update-version.sh and
# scripts/release-auto.sh. Each case runs the real scripts in a throwaway
# project with a stubbed release.sh.
#

set -u

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
LEGACY_VERSION_FILE="/tmp/foldingkit_version.txt"
LEGACY_BUILD_FILE="/tmp/foldingkit_build.txt"

failures=0
work=""

fail() {
    echo "FAIL: $*" >&2
    failures=$((failures + 1))
}

cleanup() {
    [ -n "$work" ] && rm -rf "$work"
    rm -f "$LEGACY_VERSION_FILE" "$LEGACY_BUILD_FILE"
}
trap cleanup EXIT

setup_project() {
    cleanup
    work="$(mktemp -d "${TMPDIR:-/tmp}/foldingkit-release-test.XXXXXX")"
    mkdir -p "$work/FoldingKit.xcodeproj" "$work/scripts" "$work/files" "$work/tmp"
    cp "$ROOT/scripts/update-version.sh" "$ROOT/scripts/release-auto.sh" "$work/scripts/"
    printf '#!/bin/bash\necho "$@" > "%s/release-args"\n' "$work" > "$work/scripts/release.sh"
    chmod +x "$work/scripts/"*.sh
    printf 'CURRENT_PROJECT_VERSION = 20;\nMARKETING_VERSION = 1.0.0;\n' \
        > "$work/FoldingKit.xcodeproj/project.pbxproj"
    printf 'original\n' > "$work/files/existing"
    git -C "$work" init -q
}

run_in_project() {
    (cd "$work" && TMPDIR="$work/tmp" "$@") > "$work/run.out" 2>&1
}

expect_existing_file_untouched() {
    if [ "$(cat "$work/files/existing")" != "original" ]; then
        fail "$1: wrote through a symlink into an existing file"
    fi
}

expect_build() {
    if ! grep -q "CURRENT_PROJECT_VERSION = $2;" "$work/FoldingKit.xcodeproj/project.pbxproj"; then
        fail "$1: expected build $2 in project.pbxproj"
    fi
}

test_release_passes_version_and_build_to_release_script() {
    setup_project
    ln -s "$work/files/existing" "$LEGACY_VERSION_FILE"
    ln -s "$work/files/existing" "$LEGACY_BUILD_FILE"

    run_in_project ./scripts/release-auto.sh ios || fail "release-auto.sh exited non-zero: $(cat "$work/run.out")"

    local name="release-auto.sh"
    expect_build "$name" 21
    if [ "$(cat "$work/release-args" 2>/dev/null)" != "1.0.0 21 ios" ]; then
        fail "$name: release.sh got '$(cat "$work/release-args" 2>/dev/null)', expected '1.0.0 21 ios'"
    fi
    expect_existing_file_untouched "$name"
    if [ -n "$(ls -A "$work/tmp")" ]; then
        fail "$name: left temp files behind: $(ls -A "$work/tmp")"
    fi
}

test_update_version_without_output_dir_writes_no_temp_files() {
    setup_project
    ln -s "$work/files/existing" "$LEGACY_VERSION_FILE"
    ln -s "$work/files/existing" "$LEGACY_BUILD_FILE"

    run_in_project ./scripts/update-version.sh || fail "update-version.sh exited non-zero: $(cat "$work/run.out")"

    expect_build "update-version.sh" 21
    expect_existing_file_untouched "update-version.sh"
}

test_update_version_writes_to_output_dir() {
    setup_project
    local out="$work/out"
    mkdir -m 700 "$out"

    run_in_project ./scripts/update-version.sh "$out" || fail "update-version.sh exited non-zero: $(cat "$work/run.out")"

    [ "$(cat "$out/version" 2>/dev/null)" = "1.0.0" ] || fail "update-version.sh: wrong version in output dir"
    [ "$(cat "$out/build" 2>/dev/null)" = "21" ] || fail "update-version.sh: wrong build in output dir"
}

test_update_version_refuses_shared_output_dir() {
    setup_project
    local shared="$work/shared"
    mkdir "$shared"
    chmod 777 "$shared"
    ln -s "$work/out-elsewhere" "$work/linked-dir"
    mkdir -m 700 "$work/out-elsewhere"

    local dir
    for dir in "$shared" "$work/linked-dir" "$work/missing"; do
        if run_in_project ./scripts/update-version.sh "$dir"; then
            fail "update-version.sh accepted output dir $dir"
        fi
    done
    expect_build "update-version.sh with rejected output dir" 20
}

test_update_version_refuses_links_in_output_dir() {
    local target
    for target in existing new; do
        setup_project
        mkdir -m 700 "$work/out"
        ln -s "$work/files/$target" "$work/out/version"

        if run_in_project ./scripts/update-version.sh "$work/out"; then
            fail "update-version.sh wrote through a pre-existing link to files/$target"
        fi
        expect_existing_file_untouched "update-version.sh"
        [ ! -e "$work/files/new" ] || fail "update-version.sh created a file through a dangling link"
    done
}

test_release_passes_version_and_build_to_release_script
test_update_version_without_output_dir_writes_no_temp_files
test_update_version_writes_to_output_dir
test_update_version_refuses_shared_output_dir
test_update_version_refuses_links_in_output_dir

if [ "$failures" -ne 0 ]; then
    echo "$failures assertion(s) failed" >&2
    exit 1
fi

echo "✅ Release script tests passed"
