# Bash Scripting & DevOps Automation Project

A beginner-friendly Bash scripting project demonstrating idempotent file automation, system health monitoring, modular function libraries, and defensive scripting best practices.

## Project Structure

```text
bash-devops-project/
├── scripts/
│   ├── lib/
│   │   └── utils.sh              # Shared reusable logging & threshold functions
│   ├── 01_setup_dirs.sh          # Task 1: Idempotent directory & file creation
│   ├── 02_health_monitor.sh      # Task 2: System health check (disk, RAM, processes)
│   ├── 03_modular_monitor.sh     # Task 3: Refactored monitor sourcing lib/utils.sh
│   └── 04_safe_backup.sh         # Task 4: Defensive script with validation & trap cleanup
├── docs/                         # Supporting notes/documentation
├── screenshots/                  # Execution proof screenshots
└── README.md                     # Documentation & completion checklist
```

## Scripts Overview & Results

### 1. `scripts/01_setup_dirs.sh` — Idempotent Directory & File Setup
- **Logic:** Uses `mkdir -p` to create nested folders, an `if [ -f ... ]` check so `app.conf` is only created once (never overwritten on re-runs), and `$(date '+%Y%m%d_%H%M%S')` for timestamped log files.
- **Run:** `./scripts/01_setup_dirs.sh`
- **Result:** First run outputs `[CREATED]` for the config file; second run outputs `[SKIP]` with zero errors, proving idempotency.

### 2. `scripts/02_health_monitor.sh` — System Health Monitor
- **Logic:** Captures disk usage (`df`), memory usage (`free`), and running processes (`ps`) into variables using `awk` and `sed`, compares against 80% thresholds using `if`, and reports health via exit codes (`$?`).
- **Run:** `./scripts/02_health_monitor.sh`
- **Result:** Reported Disk at 1%, Memory at 10%, 52 processes, and returned exit code `0` (healthy).

### 3. `scripts/lib/utils.sh` & `scripts/03_modular_monitor.sh` — Modular Functions
- **Logic:** Moves reusable `log_msg` and `check_threshold` functions (using `$1`, `$2`, `$3`, and `local` variables) into `scripts/lib/utils.sh` and loads them with `source`.
- **Run:** `./scripts/03_modular_monitor.sh 80 5`
- **Result:** Passed with default limits (`status: 0`) and properly triggered `[WARN]` + exit code `1` when tested with a 5% memory limit.

### 4. `scripts/04_safe_backup.sh` — Input Validation & Defensive Safety
- **Logic:** Enables `set -euo pipefail`, validates missing/invalid/root (`/`) directory inputs, uses a temporary file (`mktemp`), and registers `trap` handlers for `EXIT`, `INT`, and `TERM` so temporary files are always cleaned up.
- **Run:** `./scripts/04_safe_backup.sh demo-workspace`
- **Result:** Safely blocked missing and fake paths with `[ERROR]` messages; scanned `demo-workspace` (5 items) and automatically deleted `/tmp/tmp.*` via `trap`.

## Completion Checklist

- [x] **Task 1:** Idempotent directory and file creation script with timestamps completed and tested across multiple runs.
- [x] **Task 2:** System health monitor capturing `df`, `free`, and `ps` with threshold checks and exit codes (`$?`) completed.
- [x] **Task 3:** Logic refactored into modular functions using `local`, arguments (`$1`, `$2`, `$3`), and sourced from `scripts/lib/utils.sh`.
- [x] **Task 4:** Defensive settings (`set -euo pipefail`), path/input validation, and `trap` cleanup implemented and verified.
- [x] **Task 5:** Project organized into `scripts/`, `docs/`, `screenshots/`, documented in `README.md`, and verified with screenshots.
