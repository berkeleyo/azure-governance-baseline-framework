# Security

## Principles

- No secrets or identifiers stored in repo
- Least privilege: scripts operate with minimum RBAC required
- Audit-first: enforce only after adoption

## RBAC guidance (examples)

- Reporting:
  - Reader at subscription scope
- Remediation:
  - Tag Contributor or Contributor at scoped RG/subscription (prefer least scope)

## Operational controls

- Change control for policy assignment changes
- Code review for remediation script modifications
- Scheduled drift detection with evidence retention
