# HEP Codium

A code editor for particle physicists and other scientists, forked from [VSCodium](https://github.com/VSCodium/vscodium)
(MIT-licensed builds of the open-source VS Code core, extensions from Open VSX).

**Why a fork:** AI agents working on blinded analyses must not see protected results. Today that "membrane" is a rule the
agent follows; in HEP Codium the editor itself serves every file read, write and terminal an agent makes, so refused files
are never returned and terminal output is filtered: enforcement instead of discipline.

**What it adds** (plan: [docs/hep/PLAN.md](docs/hep/PLAN.md)):
- enforced membrane for agents (core file-system hook, filtered agent terminal, audit log, red-team tests in CI);
- built-in agents over the Agent Client Protocol (opencode by default; Claude Code, Gemini CLI, ...);
- analysis panels: ROOT/uproot browser, Snakemake DAG with Condor jobs, grid proxy / CERN SSO helpers;
- writing and team: Overleaf sync, RAG "brains" search, Mattermost notifications, decision records.

**Branches:** `master` mirrors upstream VSCodium untouched; `hep` is the product branch (build: `./build.sh` as upstream,
CI: `.github/workflows/ci-build-linux.yml` on pushes to `hep`). Sync: `scripts/hep/sync-upstream.sh`.

Not affiliated with Microsoft, VSCodium or CERN. Code: MIT (see LICENSE).
