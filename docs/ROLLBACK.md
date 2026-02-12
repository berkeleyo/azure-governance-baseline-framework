# Rollback

Rollback strategies depend on the control type.

## Reporting scripts
- No rollback required (read-only)

## Policy assignments
- Remove or scope down assignments
- Revert Deny to Audit if disruption occurs

## Tag remediation
- Use exported backup in `out/tag-backup.json`
- Apply `scripts/Restore-Tags.ps1 -Apply` to restore prior tag state
