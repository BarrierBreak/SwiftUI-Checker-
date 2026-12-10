#!/bin/sh
#
#  Run Script build phase for the app target. Writes the three JSON files the A11yInspect
#  framework reads at scan time into the built app bundle:
#
#    a11y_source_index.json            line numbers for findings
#    source_lint_findings.json         the SwiftUI source rules (contrast, role, state, ...)
#    source_lint_findings_xctest.json  the same, for the XCTest runner
#
#  This replaces the A11yInspectSourceIndex build-tool plugin from the SPM package, which is
#  gone now that the project links A11yInspectTestCases.xcframework directly. Needs python3 and
#  ENABLE_USER_SCRIPT_SANDBOXING = NO on the app target.

set -eu

HERE="$(cd "$(dirname "$0")" && pwd)"
SOURCES="${SRCROOT}/${TARGET_NAME}"
OUT="${TARGET_BUILD_DIR}/${UNLOCALIZED_RESOURCES_FOLDER_PATH}"

if ! command -v python3 >/dev/null 2>&1; then
    echo "warning: A11yInspect: python3 not found, source findings were not generated"
    exit 0
fi

mkdir -p "$OUT"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Built in a temp folder first, so a failed run never leaves half-written JSON in the bundle.
python3 "$HERE/a11y_source_indexer.py" "$SOURCES" > "$TMP/a11y_source_index.json"
python3 "$HERE/source_role_linter.py" --json "$SOURCES" > "$TMP/source_lint_findings.json"
python3 "$HERE/source_role_linter.py" --json --xctest "$SOURCES" > "$TMP/source_lint_findings_xctest.json"

cp "$TMP"/*.json "$OUT/"
echo "A11yInspect: wrote source index and lint findings to $OUT"
