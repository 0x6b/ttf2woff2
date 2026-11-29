#!/usr/bin/env bash
set -euo pipefail

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# Embed the bytes so a local-file fetch or a fallback font cannot mask the result.
{
    printf '<!doctype html><body>Pending<script>const bytes = Uint8Array.fromBase64("'
    base64 -w0 "$1"
    cat <<'HTML'
");
new FontFace("TestFont", bytes).load().then(
    () => { document.body.dataset.result = "loaded"; document.body.textContent = "WOFF2 loaded"; },
    error => { document.body.textContent = error.message; },
);
</script></body>
HTML
} > "$tmp/check.html"

if ! "${CHROME:-google-chrome}" --headless --user-data-dir="$tmp/profile" \
    --virtual-time-budget=5000 --dump-dom "file://$tmp/check.html" > "$tmp/result.html" 2> "$tmp/chrome.log"; then
    cat "$tmp/chrome.log" >&2
    exit 1
fi
if ! grep -F '<body data-result="loaded">' "$tmp/result.html"; then
    head -c 500 "$tmp/result.html" >&2
    exit 1
fi
