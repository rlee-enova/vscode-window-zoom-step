#!/usr/bin/env bash
# Builds the VSIX and installs it into every editor CLI found:
# codium, code, code-insiders. Pass CLI names to limit it, e.g. bash install.sh codium
set -euo pipefail
cd "$(dirname "$0")"

vsix=$(bash ./build.sh)
clis=("$@")
[ ${#clis[@]} -eq 0 ] && clis=(codium code code-insiders)

installed=0
for cli in "${clis[@]}"; do
  if command -v "$cli" >/dev/null 2>&1; then
    echo "Installing into $cli"
    "$cli" --install-extension "$vsix" --force
    installed=1
  fi
done

if [ "$installed" -eq 0 ]; then
  echo "No editor CLI found (${clis[*]})." >&2
  echo "In VSCodium run: Shell Command: Install 'codium' command in PATH, then re-run." >&2
  echo "Or install $vsix from the Extensions view: ... menu > Install from VSIX." >&2
  exit 1
fi
echo "Done. Reload the editor window (Developer: Reload Window)."
