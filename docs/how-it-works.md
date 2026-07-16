# How cyber-lab-design works

## Design philosophy

Most "lab guides" are static: a fixed topology you follow whether or not it fits your goal, your
hardware, or where you are in your learning. This skill inverts that. It treats lab design as a
**planning problem tuned to one operator** and produces a spec dense enough to build from with no
follow-up questions — then gets out of the way.

Three principles:

1. **Interview before design.** The five-question interview is mandatory. The single most common
   way to waste a build session is to build the wrong lab; the interview prevents it.
2. **Opinionated, not a template filler.** The skill has a *Creative Mandate*: it will push back
   on a request below your level, steer you toward Active Directory and cloud, and invent a lab
   that isn't in its knowledge base if that serves you better.
3. **Career routing.** Every design ends by placing the lab in a curriculum and flagging its
   portfolio value, so each lab compounds toward a cert or a role.

## The flow

```
user request
     │
     ▼
[INTERVIEW]  five questions, one block, wait for answers
     │
     ▼
[RECOMMEND]  name the lab type + why; push back or invent if better
     │
     ▼
[DESIGN]     all 11 sections, RAM/cost math shown, exact URLs + hostnames
     │
     ▼
[HAND OFF]   Section 11 packages diagram / monitoring / notes handoffs (optional)
```

## Why 11 sections

Each section removes a class of "…but wait, how do I actually build this?" question:

| Section | Kills the question |
|---|---|
| 1 Lab Identity | "What am I building and what does it teach?" |
| 2 Resource Budget | "Will this fit in my RAM / cloud credit?" |
| 3 VM Specs | "What exact OS/size/IP for each box?" |
| 4 Network | "How do these connect without leaking to my LAN?" |
| 5 Build Order | "What do I do first, and how do I know it worked?" |
| 6 Enterprise Realism | "Why would a real network look like this?" |
| 7 Attack Scenarios | "What do I actually practice, mapped to MITRE?" |
| 8 Snapshots | "How do I roll back safely?" |
| 9 Failure Modes | "What will bite me in *this* config?" |
| 10 Curriculum | "What do I build next?" |
| 11 Handoff | "How do I diagram / monitor / write this up?" |

## Lab-type knowledge base

The skill ships with a base set it knows when to recommend — and when to ignore in favor of
something new:

- **LAB-01 Foundation** — Kali + Metasploitable; methodology and basic exploitation.
- **LAB-02 Web Layer** — Kali + DVWA; OWASP Top 10, manual web testing.
- **LAB-03 Enterprise Core** — Win Server DC + workstations + Kali; AD attack paths. *The
  backbone lab — depth here matters most.*
- **LAB-04 Cloud Bridge** — local DC + Kali + a cloud tenant (Entra Connect, a small VM, a
  storage misconfig); hybrid identity attacks. *Direct CARTP / AZ-500 / SC-500 prep.*
- **LAB-05 Analysis Chamber** — air-gapped Win + REMnux; malware analysis.
- **LAB-06 Professional Range** — multi-segment enterprise with C2 and pivoting; the advanced
  destination.
- **AI Security Lab** — no VMs; uses an AI guardrail/wrapper project if you have one. Prompt
  injection, classifier evasion, AI red teaming.

## Configurability

Everything personal is parameterized so the skill is genuinely reusable:

- **RAM budget** scales to your host: cap VMs at `host RAM − 4GB`, warn at `host RAM − 8GB`.
- **Cloud credit** tracks against whatever budget you declare (free trial, student, PAYG).
- **Operator Profile** (skill level, hardware, hypervisor, certs, learning style) biases every
  recommendation — set it once in `SKILL.md`.

## What it deliberately does *not* do

It plans; it does not execute. It won't monitor, draw the diagram, stand up detection, write your
notes, or produce working exploits/payloads against third-party systems. Those are downstream,
optional subagents that Section 11 hands off to. Keep all practice on systems you own or are
authorized to test.
