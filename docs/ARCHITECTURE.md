# Architecture

## Data sources

- Azure Resource Graph (inventory and tag state)
- Azure Policy compliance state (enforcement)

## Control layers

1. Standards (naming + tag baseline)
2. Detection (reports + compliance data)
3. Remediation (optional, controlled)
4. Enforcement (Audit → Deny progression)

## Key risk controls

- Pilot scope first
- Dry runs by default
- Backups before remediation
- Explicit exception process
