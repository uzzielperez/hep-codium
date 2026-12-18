#!/usr/bin/env bash
# Sync HEP Codium with VSCodium. master = pristine mirror of upstream; hep = our product branch.
#   scripts/hep/sync-upstream.sh            # fast-forward master, then merge it into hep (stops on conflicts)
set -euo pipefail
git remote get-url upstream >/dev/null 2>&1 || git remote add upstream https://github.com/VSCodium/vscodium.git
git fetch upstream master
git checkout master && git merge --ff-only upstream/master && git push origin master
git checkout hep && git merge --no-edit master
echo "Merged upstream into hep. Check prepare_vscode.sh branding block and .github/workflows, then: git push origin hep"
