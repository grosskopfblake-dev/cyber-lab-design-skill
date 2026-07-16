# Changelog

All notable changes to this skill are documented here. This project follows
[Semantic Versioning](https://semver.org/).

## [1.0.0] — 2026-07-16

Initial public release, packaged as a standalone Claude Code skill.

### Added
- 11-section lab-design output spec (identity → subagent handoff).
- Five-question interview protocol enforced before any design.
- Lab-type knowledge base (LAB-01 through LAB-06 + an AI Security Lab).
- Configurable **Operator Profile** block — RAM, hypervisor, cloud budget,
  skill level, and target certs (OSCP/PNPT/CARTP/AZ-500/SC-500).
- Parameterized RAM budget (scales to host RAM) and cloud credit tracking.
- `install.sh` / `install.ps1` for global install; project-scoped install docs.
- Worked example design and a "how it works" doc.
