# Personal Claude SDLC Kit

A portable, non-destructive bundle of Claude Code configuration — your personal SDLC workflow, preferences, and skills — that can be dropped onto any machine without touching the host's existing Claude setup.

---

## What's Inside

```
sdlc/
├── CLAUDE.md          # Your personal SDLC workflow rules (injected at runtime)
├── settings.json      # Your preferences (model: haiku, theme: dark)
├── setup.sh           # One-time setup script — adds alias, installs skills
├── uninstall.sh       # Cleanly removes everything setup.sh added
└── skills/            # 30 installed Claude Code skills
```

---

## How It Works (Non-Destructive by Design)

Claude Code loads config in layers:

```
Host's ~/.claude/CLAUDE.md     ← untouched
+ Your CLAUDE.md               ← appended via --append-system-prompt-file
Host's ~/.claude/settings.json ← untouched
+ Your settings.json           ← applied via --settings for your session only
Host's ~/.claude/skills/       ← untouched
+ Your skills/                 ← copied only if the skill doesn't already exist
```

Your rules and preferences layer on top. The host's setup is never overwritten.

---

## Setup on a New Machine

**Prerequisites**: Claude Code must already be installed (`claude --version` works).

### Linux / macOS

```bash
# 1. Copy this folder to the new machine (git clone, scp, USB, etc.)
scp -r ./sdlc user@newmachine:~/sdlc

# 2. Run setup
cd ~/sdlc
chmod +x setup.sh
./setup.sh

# 3. Reload your shell
source ~/.bashrc   # or ~/.zshrc
```

### Windows (PowerShell)

```powershell
# 1. Copy this folder to the new machine (git clone, USB, etc.)

# 2. Allow local scripts to run (one-time, current user only)
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned

# 3. Run setup from inside the sdlc folder
cd C:\path\to\sdlc
.\setup.ps1

# 4. Reload your profile
. $PROFILE
```

> **Note for Windows**: Do not move the `sdlc` folder after running `setup.ps1` — the PowerShell profile stores the absolute path. If you move it, re-run `setup.ps1` to update.

That's it. `claude` now runs with your SDLC workflow layered on top.

---

## Uninstall

Removes only what was added by the setup script. Never touches the host's original Claude config.

### Linux / macOS

```bash
cd ~/sdlc
./uninstall.sh
source ~/.bashrc
```

### Windows (PowerShell)

```powershell
cd C:\path\to\sdlc
.\uninstall.ps1
. $PROFILE
```

Skills that were installed to `~/.claude/skills/` are left in place (additive, harmless). Remove manually if needed:

```bash
# Linux / macOS
rm -rf ~/.claude/skills/<skill-name>

# Windows (PowerShell)
Remove-Item -Recurse -Force "$HOME\.claude\skills\<skill-name>"
```

---

## Installed Skills (30)

| Skill | What it does |
|---|---|
| `grill-me` | Interview you relentlessly about a plan until shared understanding is reached |
| `request-refactor-plan` | Create a detailed refactor plan with tiny commits, filed as a GitHub issue |
| `review` | Review changes against standards and the originating spec in parallel |
| `diagnose` | Disciplined debug loop: reproduce → minimise → hypothesise → fix → regression-test |
| `tdd` | Test-driven development with red-green-refactor loop |
| `qa` | Interactive QA session — report bugs conversationally, agent files GitHub issues |
| `to-prd` | Turn conversation context into a PRD and publish to the project issue tracker |
| `to-issues` | Convert conversation context into GitHub issues |
| `triage` | Triage issues through a state machine driven by triage roles |
| `design-an-interface` | Generate multiple radically different interface designs in parallel sub-agents |
| `prototype` | Rapid prototyping for exploring uncertain design spaces |
| `handoff` | Compact the current conversation into a handoff document for another agent |
| `write-a-skill` | Create new agent skills with proper structure and bundled resources |
| `find-skills` | Discover and install agent skills |
| `improve-codebase-architecture` | Find deepening opportunities informed by domain language and ADRs |
| `grill-with-docs` | Stress-test a plan against the existing domain model, update docs inline |
| `setup-pre-commit` | Configure pre-commit hooks for a project |
| `git-guardrails-claude-code` | Block dangerous git commands (push, reset --hard, etc.) via hooks |
| `scaffold-exercises` | Create exercise directory structures with sections, problems, and solutions |
| `edit-article` | Edit and improve articles by restructuring and tightening prose |
| `writing-fragments` | Mine raw writing fragments as material for a future article |
| `writing-shape` | Shape raw notes into a publishable article paragraph by paragraph |
| `writing-beats` | Structure writing beats for long-form content |
| `caveman` | Simplify complex explanations to first principles |
| `zoom-out` | Step back and re-examine the broader context of a problem |
| `obsidian-vault` | Interact with an Obsidian vault |
| `ubiquitous-language` | Establish and maintain a domain ubiquitous language glossary |
| `teach` | Teach a concept interactively |
| `migrate-to-shoehorn` | Migrate a codebase to the Shoehorn pattern |
| `setup-matt-pocock-skills` | Install Matt Pocock's TypeScript-focused skill set |

---

## Your SDLC Workflow

Every code-touching task (features, bugs, refactors, config changes) follows a strict 4-stage cycle:

```
Stage 1 — Requirements   → resolve ambiguity (grill-me / AskUserQuestion)
         ↓ Stage Gate: explicit approval
Stage 2 — Design         → plan inside the codebase (EnterPlanMode)
         ↓ Stage Gate: explicit approval
Stage 3 — Implementation → execute the approved design completely
         ↓ Stage Gate: explicit approval
Stage 4 — Testing        → write tests, run suite, invoke /review
```

Each cycle gets a **Feature Label** (e.g. `auth-bugfix-01`). Memory artifacts are prefixed with that label so multiple cycles can run in parallel without interference.

When a cycle is complete: say **"done [label]"** and all memory artifacts for that label are cleaned up.

---

## Keeping the Kit Updated

When you add or update skills on your main machine, sync them back into this folder:

```bash
cp -r ~/.claude/CLAUDE.md ~/sdlc/CLAUDE.md
cp -r ~/.claude/settings.json ~/sdlc/settings.json
cp -r ~/.claude/skills/. ~/sdlc/skills/
```

Then commit and push if you keep this in a git repo.
