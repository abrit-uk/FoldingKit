#!/usr/bin/env bash
#
# The release version bump must not rewrite an existing file just because a
# symlink was planted at the shared temp names beforehand.
#
# make release runs scripts/release-auto.sh, which runs scripts/update-version.sh.
# Both entry points are exercised. The sentinel files stand in for a file the
# publishing account can write and another local account cannot.

set -u

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
VERSION_LINK="/tmp/foldingkit_version.txt"
BUILD_LINK="/tmp/foldingkit_build.txt"

failures=0

cleanup_links() {
    rm -f "$VERSION_LINK" "$BUILD_LINK" 2>/dev/null || true
}

trap cleanup_links EXIT

fail() {
    echo "FAIL: $*" >&2
    failures=$((failures + 1))
}

# Build a throwaway project so the real scripts can run without touching the repo.
prepare_work() {
    local work="$1"
    mkdir -p "$work/FoldingKit.xcodeproj" "$work/scripts" "$work/secrets"
    cp "$ROOT/scripts/update-version.sh" "$work/scripts/update-version.sh"
    cp "$ROOT/scripts/release-auto.sh" "$work/scripts/release-auto.sh"
    chmod +x "$work/scripts/update-version.sh" "$work/scripts/release-auto.sh"
    printf 'CURRENT_PROJECT_VERSION = 20;\nMARKETING_VERSION = 1.0.0;\n' \
        > "$work/FoldingKit.xcodeproj/project.pbxproj"
    printf 'sentinel-version-target\n' > "$work/secrets/version-target"
    printf 'sentinel-build-target\n' > "$work/secrets/build-target"
    chmod 600 "$work/secrets/version-target" "$work/secrets/build-target"
}

plant_links() {
    local work="$1"
    cleanup_links
    ln -s "$work/secrets/version-target" "$VERSION_LINK"
    ln -s "$work/secrets/build-target" "$BUILD_LINK"
}

assert_sentinels_unchanged() {
    local work="$1"
    local label="$2"
    local version_now build_now
    version_now="$(cat "$work/secrets/version-target" 2>/dev/null || true)"
    build_now="$(cat "$work/secrets/build-target" 2>/dev/null || true)"
    if [[ "$version_now" != "sentinel-version-target" ]]; then
        fail "$label rewrote the file linked from $VERSION_LINK (now: ${version_now:-<missing>})"
    fi
    if [[ "$build_now" != "sentinel-build-target" ]]; then
        fail "$label rewrote the file linked from $BUILD_LINK (now: ${build_now:-<missing>})"
    fi
}

run_entry() {
    local label="$1"
    local script="$2"
    local work
    work="$(mktemp -d "${TMPDIR:-/tmp}/foldingkit-temp-path.XXXXXX")"
    prepare_work "$work"
    plant_links "$work"
    (
        cd "$work"
        # Non-zero is allowed: refusing a planted link is a successful defense.
        # Not starting the script is not.
        "$script" >"$work/run.out" 2>&1
    )
    local status=$?
    if [[ "$status" -eq 127 ]]; then
        fail "$label did not start (exit 127)"
    fi
    assert_sentinels_unchanged "$work" "$label"
    # The project update sits immediately before the shared temp writes.
    # Reaching it means this run exercised that part of the script.
    if ! grep -q 'CURRENT_PROJECT_VERSION = 21;' "$work/FoldingKit.xcodeproj/project.pbxproj"; then
        fail "$label did not reach the version bump that performs the temp-file handoff (exit $status)"
    fi
    rm -rf "$work"
    cleanup_links
}

run_entry "update-version.sh" "./scripts/update-version.sh"
run_entry "release-auto.sh" "./scripts/release-auto.sh"

if [[ "$failures" -ne 0 ]]; then
    echo "$failures assertion(s) failed" >&2
    exit 1
fi

echo "temp path symlink checks passed"
exit 0
