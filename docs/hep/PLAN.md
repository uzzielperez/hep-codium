# Plan: a physics-analysis IDE (fork of Code-OSS)

## Goal
An editor for particle physicists where agents work safely on blinded analyses: the membrane is enforced by the IDE, not by agent discipline.

## Decisions to settle from documents first (per our rule)
- Base: Code-OSS (MIT) via the VSCodium build scripts, extensions from Open VSX; Antigravity/Cursor are closed forks, so we can't start from them.
- Name, icon and licence (MIT for our code), repo on gitlab.cern.ch with CI builds for Linux, macOS and the web (code-server style for SWAN/lxplus).

## Phase 0: skeleton (1 week)
- Fork VSCodium, rebrand, reproducible CI build, an upstream-merge script and a monthly sync policy.
- Ship a "physics" default profile: Python, Jupyter, C++, LaTeX, Snakemake, YAML.

## Phase 1: the enforced membrane (2–3 weeks, the reason to fork)
- A core file-system provider hook: every read by an agent or extension goes through membrane_check; DENY means the bytes are never returned.
- An agent terminal: commands run through a wrapper that filters output (membrane_filter) and blocks chained check+read patterns.
- A blinded-mode status bar switch plus an audit log of every crossing; red-team suite in CI (port heldout-v2).

## Phase 1b: built-in agents (2–3 weeks)
- Agent panel speaking the Agent Client Protocol (ACP): plug in opencode (default, MIT, already used with our RAG brains), Claude Code, Gemini CLI or others.
- The IDE serves the agent's file reads, writes and terminals (ACP client side), so every agent goes through the enforced membrane.
- Our MCP servers built in: rag-memory brains, Overleaf, DALI board; skills (membrane, dali, pipeline-dag-site) as agent presets.
- Multi-agent view: the board's tasks, each agent's lease and Mattermost posts in one pane.

## Phase 2: analysis panels (built-in extensions, 3–4 weeks)
- ROOT/uproot browser: trees, branches, quick histograms (protected files show only verdicts).
- Snakemake DAG panel with live status, plus Condor jobs; DALI board side pane.
- Grid proxy and CERN SSO helpers, with proxy expiry in the status bar.

## Phase 3: writing and team (2–3 weeks)
- Overleaf two-way sync (one-file token in ~/.git-credentials), "send plot or table to the note".
- RAG brains search panel; Mattermost notifications; decision records with rationale.

## Phase 4: deploy and evaluate (2 weeks)
- Web build on SWAN/code-server behind SSO; onboarding guide.
- Agentic evals: same tasks with and without IDE enforcement; leaks, speed, human interventions.

## Risks
- Upstream churn (monthly merges); hooks in the core may conflict.
- Agents with their own shell outside the IDE bypass it: enforce by running agents only inside the IDE sandbox.
- Effort: about 3 months part-time; Run 2 work keeps priority.

## First step if approved
- Phase 0 skeleton and a spike to check the core file-system hook in Phase 1.
