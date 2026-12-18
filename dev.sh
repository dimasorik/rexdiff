#!/bin/sh
# dev.sh rebuilds rexreview and opens it in the rexreview-test session, next
# to an "agent" pane. CONFIG (JSON settings) and ARGS pass to rexreview.
set -e
BIN=/tmp/rexreview-dev/rexreview
cd "$(dirname "$0")"
S=rexreview-test; R=${REXREVIEW_DEMO:-$PWD}
if ! git -C "$R" rev-parse --show-toplevel >/dev/null 2>&1; then
  echo "dev.sh: not a Git working tree: $R (set REXREVIEW_DEMO to a repository)" >&2
  exit 1
fi
go build -o "$BIN" ./cmd/rexreview
export PATH="${REX_BIN_DIR:+$REX_BIN_DIR:}$PATH"
has() { rex block inspect "$1" -s $S --json >/dev/null 2>&1; }
rex ls | grep -q "^$S " || rex new $S --cwd "$R" -- "${SHELL:-/bin/sh}" >/dev/null
has agent || { rex run -s $S --label agent --cwd "$R" -- "${SHELL:-/bin/sh}" >/dev/null; sleep 1; }
for id in $(rex api call -s $S session.list_blocks '{}' | python3 -c 'import json,sys;[print(b["block_id"]) for b in json.load(sys.stdin)["blocks"] if b.get("label")=="rexreview"]'); do
  rex api call -s $S block.close "{\"block_id\":\"$id\"}" >/dev/null 2>&1 || true
done
sleep 0.5
rex split -s $S -b agent --label rexreview --ratio 70 --cwd "$R" -- "$BIN" -config "${CONFIG:-}" -log /tmp/rexreview.log --agent agent $ARGS >/dev/null
sleep 0.5
rex block call -s $S -b rexreview resize "{\"columns\":${COLS:-170},\"rows\":${ROWS:-30}}" >/dev/null
sleep 1.5
echo "agent: $(has agent && echo ok) rexreview: $(has rexreview && echo ok)"
