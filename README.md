# cyber-lab-design

A **[Claude Code](https://claude.com/claude-code) skill** that designs complete, buildable
cybersecurity lab specifications — so you can go from *"I want to practice kerberoasting"* to a
fully-specced, ready-to-build lab in one shot, with **zero follow-up questions**.

It plays a senior red-team-operator persona: it interviews you, recommends (or invents) the right
lab, and emits an 11-section spec covering VM topology, RAM/cost budgets, build order, enterprise
realism, MITRE-mapped attack scenarios, snapshot strategy, and where the lab sits in your
curriculum. **Design and planning only** — it hands off cleanly to optional diagram, monitoring,
and note-taking subagents; it never touches your infrastructure.

---

## What it does

- **Interviews first, always.** Five questions in one block before it designs anything — so your
  build window isn't wasted on the wrong lab.
- **Recommends or pushes back.** It won't hand an intermediate operator another trivial box; it
  steers toward Active Directory and cloud, and it will invent a novel lab if that serves you.
- **Emits a complete spec** — all 11 sections, RAM/cost math shown, exact download URLs,
  hostnames, snapshot names, and per-step verification outcomes.
- **Tunes to your profile** — host RAM, hypervisor, cloud budget, skill level, and target certs
  (OSCP, PNPT, CARTP, AZ-500, SC-500, …).
- **Career-aware.** Every design flags portfolio value and what to build next.

### The 11 sections of every design
1. Lab Identity (name, scenario, kill-chain coverage)
2. Resource Budget (RAM + cloud cost math)
3. VM Specifications
4. Network Architecture (with ASCII topology)
5. Build Order (phased, checkboxed, verifiable)
6. Enterprise Realism (fictional company, misconfigs with *why*)
7. Attack Scenarios (MITRE-mapped, easy → hard)
8. Snapshot Strategy
9. Failure-Mode Warnings
10. Curriculum Position
11. Subagent Handoff

---

## Install

This is a standard Claude Code skill: a directory containing `SKILL.md`. There are two ways to
load it.

### Option A — Global (available in every session, any directory)

```bash
# macOS / Linux / WSL
bash install.sh
```
```powershell
# Windows PowerShell
.\install.ps1
```

This copies the skill to `~/.claude/skills/cyber-lab-design/` (`%USERPROFILE%\.claude\skills\` on
Windows).

**Or copy it by hand:**
```bash
mkdir -p ~/.claude/skills/cyber-lab-design
cp SKILL.md ~/.claude/skills/cyber-lab-design/SKILL.md
```
```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills\cyber-lab-design" | Out-Null
Copy-Item .\SKILL.md "$env:USERPROFILE\.claude\skills\cyber-lab-design\SKILL.md"
```

### Option B — Project-scoped (available only inside one project)

Drop the skill into the project's `.claude/skills/` directory:
```bash
mkdir -p /path/to/project/.claude/skills/cyber-lab-design
cp SKILL.md /path/to/project/.claude/skills/cyber-lab-design/SKILL.md
```
It's then active automatically whenever you run `claude` from that project — no install step, it
travels with the repo.

### Verify it loaded
Start a Claude Code session and ask:

> **design a lab so I can practice kerberoasting**

Correct behavior = the skill **asks the five-question interview first**, then recommends a lab
type (likely the Active Directory lab) before producing the full 11-section design. If it doesn't
trigger, confirm `SKILL.md` is at `~/.claude/skills/cyber-lab-design/SKILL.md` (global) or
`<project>/.claude/skills/cyber-lab-design/SKILL.md` (project), and that you launched `claude`
from inside the project for the project-scoped case.

---

## Configure your operator profile

The skill personalizes designs to **you**. Open `SKILL.md`, find the
**Operator Profile — Configure This** section, and set your fields once (RAM, hypervisor, cloud
budget, skill level, target certs, learning style). If you skip this, the skill just asks for the
missing pieces during the interview.

```
OPERATOR PROFILE (edit these)
  Skill level:        Intermediate
  Career goal:        cloud red-team operator
  Host hardware:      32GB RAM, VMware Workstation, Windows host, WSL
  Cloud budget:       Azure free trial ($200/30d then 12-mo free tier)
  Target certs:       CARTP, PNPT, AZ-500/SC-500
  Learning style:     one lab at a time (build → use → teardown → next)
```

---

## Usage examples

| You say… | It does… |
|---|---|
| `design a lab so I can practice kerberoasting` | Interview → recommends the AD lab → full spec |
| `what lab should I build next?` | Interview (incl. "what did you last run?") → curriculum-aware pick |
| `/lab-design azure hybrid` | Interview → LAB-04 Azure Hybrid "Cloud Bridge" spec |
| `I want to practice AV evasion` | May invent a malware/sandbox lab and explain why |
| `build me a lab for CARTP` | Cert-targeted design mapped to CARTP objectives |

See [`examples/ad-lab-sample-design.md`](examples/ad-lab-sample-design.md) for a full worked
output, and [`docs/how-it-works.md`](docs/how-it-works.md) for the design philosophy and the
lab-type knowledge base.

---

## Requirements

- **[Claude Code](https://claude.com/claude-code)** (or another Claude client that discovers
  `SKILL.md` skills).
- That's it — the skill is a single Markdown file. No dependencies, no network calls. It only
  **plans**; you build the lab yourself with your own hypervisor / cloud account.

---

## Scope & safety

This skill designs **practice labs on infrastructure you own** — self-hosted VMs and your own
cloud subscriptions — for authorized learning, CTF prep, and cert study. It produces *lab
specifications*, not exploits or working payloads against third-party systems. Keep your practice
to systems you own or are explicitly authorized to test.

---

## License

[MIT](LICENSE).

## Contributing

Issues and PRs welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). Good first contributions: new
lab types for the knowledge base, additional cert mappings, or spin-off design skills
(`azure-lab-design`, `ad-lab-design`, …).
