<div align="center">

# 🧭 helper

Global capability navigation, frequency-ranked JIT routing, and workspace skill mount manager for AI coding agents.

[![License: MIT](https://img.shields.io/badge/license-MIT-yellow.svg)](LICENSE)
[![Python 3](https://img.shields.io/badge/python-3.9%2B-blue.svg)](bin/helper)
[![Skills](https://skills.sh/b/cycliclab/helper)](https://skills.sh/cycliclab/helper/helper)

**[English](README.md) · [简体中文](README-zh.md)**

</div>

`helper` keeps your agent's baseline context slim while giving instant access to dozens of cold-storage skills and nested JIT routers. It routes capabilities across **JIT Read**, **Nested JIT Router**, and **Workspace Mount** modes, with automatic popularity ranking and one-command baseline reset.

## Highlights

- **Zero-bloat cold storage**: Only core baseline skills stay resident in your prompt; domain and cold-storage skills load on demand via JIT path resolution.
- **Three-part CLI parsing**: `bin/helper` splits `<skill> [subskill] [prompt...]` automatically — expanding nested routers, fuzzy-matching sub-skills, and forwarding trailing prompts (with spaces preserved) for same-turn execution.
- **Dynamic Workspace Mount (`MOUNT`)**: Temporarily symlinks heavy domain skills into your active skills directory and updates `skills.json` (on Antigravity / `gemini-multi` runtimes using the `CORE_SKILLS_BASELINE` 20-skill baseline), then cleanly unmounts everything with `helper reset`.
- **Frequency + recency scoring**: Ranks capabilities dynamically (`60%` invocation frequency + `40%` recency decay) in `hub_stats.json`.

## Requirements

- Python 3.9+
- An agent runtime supporting `SKILL.md` directories (e.g., Antigravity CLI, Gemini CLI, Claude Code; `skills.json` whitelisting and `reset` baseline target Antigravity / `gemini-multi`)

## Installation

```bash
# 1. Install the skill definition
mkdir -p ~/.agents/skills
cp -r skills/helper ~/.agents/skills/

# 2. Install the CLI entrypoint
mkdir -p ~/.local/bin
install -m 755 bin/helper ~/.local/bin/helper

# 3. Initialize hub_stats.json (use sample entries; ~/ paths are expanded at runtime)
mkdir -p ~/.gemini/config
cp skills/helper/references/hub_stats.example.json ~/.gemini/config/hub_stats.json

# 4. (Optional, Antigravity / gemini-multi) Ensure skills.json exists if using MOUNT / reset
# Schema: {"entries": [{"path": "<absolute-skills-dir>", "include_only": [...]}]}
```

Environment overrides (optional): `GEMINI_CONFIG_DIR`, `AGENTS_HOME`, `HELPER_HUB_STATS`, `HELPER_SKILLS_JSON`.

## Usage

```bash
# Show CLI help
~/.local/bin/helper --help

# List all indexed capabilities sorted by score
~/.local/bin/helper

# Dispatch by numeric index, identifier, or router alias (matt, gstack, reverse-router)
~/.local/bin/helper 1
~/.local/bin/helper idea-refine

# Dispatch or expand a nested JIT router (expand/show/inspect aliases supported)
~/.local/bin/helper ask-matt
~/.local/bin/helper expand ask-matt tdd "add unit tests for auth"

# Reset all dynamically mounted skills back to the 20-skill core baseline
~/.local/bin/helper reset
```

## Repository Structure

```text
helper/
├── README.md
├── README-zh.md
├── LICENSE
├── .gitignore
├── bin/
│   └── helper                         # Portable Python CLI router & mount manager
├── skills/
│   └── helper/
│       ├── SKILL.md                   # Skill specification & continuation contract
│       └── references/
│           └── hub_stats.example.json # Starter capability registry template
└── evals/
    ├── trigger-eval-set.json          # Trigger positive/negative eval queries
    └── run_self_test.sh               # Self-test & CLI parsing verification
```

## Quality Evidence

Run the built-in self-test harness:

```bash
bash evals/run_self_test.sh
```

## License

[MIT](LICENSE)
