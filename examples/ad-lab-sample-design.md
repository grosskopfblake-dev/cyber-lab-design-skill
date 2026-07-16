# Example — "design a lab so I can practice kerberoasting"

A trimmed, illustrative transcript showing how `cyber-lab-design` responds. Real output is
longer (all 11 sections, fully expanded); this shows the shape and the enforced interview.

---

**You:** design a lab so I can practice kerberoasting

**Skill:** Before I design anything, five quick questions (answer all — I won't build the wrong
lab on your time):

1. What do you want to be **able to do** when this lab is done?
2. How much time do you have to **build** it today?
3. Targeting a specific **cert / platform / engagement type**?
4. What was the **last** thing you practiced?
5. Any **constraints** today (RAM free, internet, a tool to learn)?

**You:** 1) Request + crack service tickets and move laterally. 2) ~2 hours. 3) PNPT, later
CARTP. 4) A basic Kali + Metasploitable box. 5) 32GB host, VMware, no cloud today.

**Skill:** Recommendation: **LAB-03 Active Directory — "The Enterprise Core."** Kerberoasting
only exists in a domain, and you've outgrown single-box work — this is the right next step and
it's the backbone for your PNPT → CARTP path. Here's the full spec.

---

## Section 1 — Lab Identity
- **Lab name:** *Meridian Freight — "The Enterprise Core"*
- **Scenario:** Meridian Freight, a 400-person logistics firm, mid-maturity IT. One aging DC,
  a couple of workstations, service accounts nobody rotates.
- **Purpose:** practice AD attack paths end-to-end — kerberoasting, lateral movement, DA.
- **Complexity:** Intermediate · **Build:** ~90 min · **Practice:** 4–6 hrs across scenarios.
- **Preps for:** PNPT (core), CRTP, groundwork for CARTP.
- **Kill-chain coverage:** Recon ✅ · Initial Access ⚠️ · Execution ✅ · Persistence ✅ ·
  PrivEsc ✅ · Defense Evasion ⚠️ · Credential Access ✅ · Discovery ✅ · Lateral Movement ✅ ·
  Collection ⚠️ · Impact ❌ (→ build LAB-06 for impact/C2 depth next).

## Section 2 — Resource Budget (32GB host → 28GB cap, warn 24GB)
| VM | OS | RAM | CPU | Disk | Role | Net |
|----|----|-----|-----|------|------|-----|
| CORP-DC01 | Win Server 2019 | 4GB | 2 | 60GB | Domain Controller | host-only |
| WKSTN-HR-01 | Win 10 | 4GB | 2 | 50GB | Domain workstation | host-only |
| WKSTN-IT-02 | Win 10 | 4GB | 2 | 50GB | Domain workstation | host-only |
| KALI | Kali | 4GB | 2 | 40GB | Attack box | NAT + host-only |

`RAM TOTAL: 16GB / 28GB (12GB remaining) → STATUS: ✅ Safe`

## Section 3 — VM Specifications
```
CORP-DC01 — Domain Controller
OS: Windows Server 2019 (Eval)  RAM: 4GB | CPU: 2 | Disk: 60GB
Hostname: CORP-DC01   IP: 192.168.56.10   Net: host-only (vmnet segment)
Download: https://www.microsoft.com/evalcenter (Windows Server 2019)
Set up: promote to DC, domain corp.local; create the SPN service account below.
Snapshot after setup: CORP-DC01-clean-2026-07-16
```
*(WKSTN-HR-01, WKSTN-IT-02, KALI specced the same way in a full design.)*

## Section 6 — Enterprise Realism (excerpt)
- **Company:** Meridian Freight · 400 staff · logistics · mid IT maturity.
- **Weak-by-design service account:** `svc_sql / Summer2023!` — MSSQL SPN, never rotated.
  *Why real:* service accounts get long-lived weak passwords and any domain user can request
  their ticket. *Enables:* kerberoasting → offline crack → lateral movement.

## Section 7 — Attack Scenarios (excerpt)
```
SCENARIO 2: "Roast the Vault"
  Objective: crack svc_sql via kerberoasting
  Difficulty: Intermediate
  MITRE: T1558.003 (Kerberoasting), T1078 (Valid Accounts)
  Tools: Impacket GetUserSPNs.py -> hashcat -m 13100
  Start: any domain user creds on KALI
  Success: recover svc_sql cleartext and authenticate as it
  Real-world relevance: near-universal AD finding
  Estimated time: 30–45 min
```

## Section 10 — Curriculum Position (excerpt)
```
LEARNING PATH: single-box → [THIS LAB: AD Core] → Azure Hybrid (LAB-04) → Full Range (LAB-06)
WHAT TO BUILD NEXT: LAB-04 Azure Hybrid — carries kerberoasting into hybrid identity for CARTP.
PORTFOLIO VALUE: worth a writeup — "Kerberoasting a Realistic AD Lab End-to-End."
```

*(Sections 4, 5, 8, 9, 11 omitted here for brevity — a real design includes them in full.)*
