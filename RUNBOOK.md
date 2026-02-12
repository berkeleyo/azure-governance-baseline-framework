# RUNBOOK — Azure Governance Baseline Framework

## Purpose

Operational guide for rolling out naming + tagging governance using an audit-first approach with clear validation and rollback.

---

## Pre-flight

- [ ] Confirm target scope (management group vs specific subscriptions)
- [ ] Confirm naming standard and approved exceptions list
- [ ] Confirm tag baseline (required tags + allowed values where applicable)
- [ ] Confirm remediation ownership (who fixes what, and how)
- [ ] Confirm reporting destination (local CSV, storage account, or CI artifact)

---

## Step 1 — Baseline discovery (no changes)

Run:
- `scripts/Report-NonCompliance.ps1`

Outputs:
- `out/noncompliant-resources.csv`
- `out/noncompliant-tags.csv`
- `out/noncompliant-names.csv`

Validation:
- Spot check 10 resources across different types
- Confirm naming rule matches intended standard
- Confirm tag baseline correctly flags missing/invalid tags

Rollback:
- Not applicable (read-only)

---

## Step 2 — Policy staging (audit-first)

- Deploy policy definitions and initiatives (Audit / DeployIfNotExists)
- Assign at a limited scope first (pilot subscription or test MG)

Validation:
- Confirm policy compliance data appears within expected window
- Compare policy findings with script outputs for consistency

Rollback:
- Remove assignments at pilot scope
- Keep definitions/initiatives if they are shared building blocks

---

## Step 3 — Controlled remediation (tags)

Run in dry-run mode first:
- `scripts/Remediate-Tags.ps1`

Then apply:
- `scripts/Remediate-Tags.ps1 -Apply`

Validation:
- Confirm tags applied only where intended
- Confirm no overwriting of existing tag values unless explicitly configured

Rollback:
- If you changed tags incorrectly, revert from the exported backup:
  - `out/tag-backup.json`
  - use `scripts/Restore-Tags.ps1 -Apply`

---

## Step 4 — Tightening enforcement (optional)

- After adoption, move selected controls toward Deny where appropriate
- Keep exceptions explicit and reviewed

Validation:
- Confirm deployments fail only when they violate the intended standards
- Confirm exception process is documented

Rollback:
- Set assignments back to Audit
- Remove Deny assignments if they cause undue disruption

---

## Operate

- Run reporting weekly (or integrate into CI)
- Monthly governance review:
  - top offenders
  - recurring exceptions
  - policy drift and coverage gaps
