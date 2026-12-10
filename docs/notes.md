# Bash Automation Notes
- Idempotency: mkdir -p and file existence checks allow safe re-runs.
- Monitoring: df, free, ps parsed with awk/sed and checked via exit codes ($?).
- Modularity: Reusable functions in scripts/lib/utils.sh using local and source.
- Safety: set -euo pipefail, input validation, and trap cleanup handlers.
