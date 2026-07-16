# Contributing to cyber-lab-design

Thanks for your interest! This is a single-file Claude Code skill (`SKILL.md`) plus repo
furniture, so contributions are lightweight.

## Ways to contribute

- **New lab types** — add an entry to the *Lab Type Knowledge Base* in `SKILL.md` (follow the
  existing one-line format: name · components · RAM · network · tools · what it teaches · what's
  next).
- **Cert mappings** — extend the cert coverage in Section 10 / the knowledge base (CRTP, CRTO,
  OSEP, SC-200, etc.).
- **Spin-off skills** — propose a specialized design skill (`azure-lab-design`, `ad-lab-design`,
  `malware-lab-design`, …). The skill already knows how to self-extend.
- **Docs & examples** — more worked designs in `examples/`.

## Ground rules

- Keep the skill **design/planning only**. It must never produce working exploits, payloads
  against third-party systems, or step-by-step attacks beyond a lab build order.
- Keep everything **profile-configurable** — don't hardcode one person's hardware, budget, or
  certs. Use the Operator Profile block.
- The five-question interview is **load-bearing** — don't remove it.

## Workflow

1. Fork and branch.
2. Make your change to `SKILL.md` (and `CHANGELOG.md`).
3. Smoke-test: install locally and confirm the interview still fires and a design still emits all
   11 sections.
4. Open a PR describing what you changed and why.
