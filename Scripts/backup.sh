#!/data/data/com.termux/files/usr/bin/bash

# ==========================================================
# KDCN CLOUD-ONLY BACKUP SYSTEM v4.0
# ==========================================================
# Approved sources:
#   ~/KDCN37K/
#   ~/KDCN47K/
#   ~/KDCN/
#   ~/KDCN-RM/
#
# Destination:
#   gdrive-backup:/
#
# Logging:
#   gdrive-backup:KDCN-CLOUD-BACKUP-LOGS/
#
# Default mode: DRY RUN
# Real backup:   bash backup.sh --execute
#
# Uses rclone copy; does not delete remote-only files.
# No local archives or configuration backups are created.
# ==========================================================

set -Eeuo pipefail
umask 077

readonly VERSION="4.0"
readonly REMOTE="gdrive-backup"
readonly LOG_DIR="KDCN-CLOUD-BACKUP-LOGS"

readonly -a WORKSPACES=(
    "KDCN37K"
    "KDCN47K"
    "KDCN"
    "KDCN-RM"
)

DRY_RUN=true

case "${1:---dry-run}" in
    --dry-run)
        DRY_RUN=true
        ;;
    --execute)
        DRY_RUN=false
        ;;
    *)
        echo "Usage: bash $0 [--dry-run|--execute]"
        exit 2
        ;;
esac

RUN_ID="$(date '+%Y%m%d-%H%M%S')"
START_TIME="$(date '+%Y-%m-%d %H:%M:%S %Z')"

# Temporary operational log. Removed when the script exits.
# This is not a local backup archive.
LOG_FILE="$(mktemp "${TMPDIR:-/tmp}/kdcn-cloud-backup.XXXXXX")"

cleanup() {
    rm -f -- "$LOG_FILE"
}
trap cleanup EXIT

log() {
    printf '[%s] %s\n' \
        "$(date '+%Y-%m-%d %H:%M:%S %Z')" "$*" |
        tee -a "$LOG_FILE"
}

fail() {
    log "ERROR: $*"
    exit 1
}

on_error() {
    local code=$?
    trap - ERR
    log "ERROR: Backup stopped unexpectedly (exit code $code)."
    exit "$code"
}
trap on_error ERR

log "=================================================="
log "KDCN CLOUD-ONLY BACKUP SYSTEM v${VERSION}"
log "Run ID: ${RUN_ID}"
log "Started: ${START_TIME}"
log "Remote: ${REMOTE}:"
log "Mode: $([ "$DRY_RUN" = true ] && echo DRY-RUN || echo EXECUTE)"
log "=================================================="

# ----------------------------------------------------------
# STEP 1: Verify required software
# ----------------------------------------------------------

command -v rclone >/dev/null 2>&1 ||
    fail "rclone is not installed or is not in PATH."

# ----------------------------------------------------------
# STEP 2: Validate approved source directories
# ----------------------------------------------------------

for workspace in "${WORKSPACES[@]}"; do
    source_dir="$HOME/$workspace"

    [[ -d "$source_dir" ]] ||
        fail "Required workspace does not exist: $source_dir"

    log "Source validated: $source_dir"
done

# Explicitly ensure the excluded website directory is not
# present in the approved source list.
for workspace in "${WORKSPACES[@]}"; do
    [[ "$workspace" != "kingman-site" ]] ||
        fail "The website directory must not be backed up."
done

# ----------------------------------------------------------
# STEP 3: Validate the selected Google Drive remote
# ----------------------------------------------------------

rclone listremotes |
    grep -Fx "${REMOTE}:" >/dev/null ||
    fail "rclone remote ${REMOTE}: is not configured."

log "Checking access to Google Drive remote ${REMOTE}:"

rclone lsf "${REMOTE}:" >/dev/null ||
    fail "Cannot access ${REMOTE}:. Check authentication and connection."

log "Remote connection check passed."

# ----------------------------------------------------------
# STEP 4: Define exclusions
# ----------------------------------------------------------

EXCLUDES=(
    # Git metadata: root-level and nested repositories
    "--exclude=/.git/**"
    "--exclude=**/.git/**"
    "--exclude=**/.git"

    # Dependencies and generated files
    "--exclude=**/node_modules/**"
    "--exclude=**/__pycache__/**"
    "--exclude=**/.venv/**"
    "--exclude=**/venv/**"
    "--exclude=**/pkg/mod/**"
    "--exclude=**/go/pkg/mod/**"
    "--exclude=**/groq-bot/venv/**"
    "--exclude=**/.cache/**"
    "--exclude=**/.pytest_cache/**"
    "--exclude=**/*.pyc"

    # Local backup directories
    "--exclude=/Backups/**"
    "--exclude=**/Backups/**"
)

log "Configured exclusions:"
for rule in "${EXCLUDES[@]}"; do
    log "  $rule"
done

# ----------------------------------------------------------
# STEP 5: Back up the four approved workspaces
# ----------------------------------------------------------

OVERALL_STATUS="SUCCESS"

for workspace in "${WORKSPACES[@]}"; do
    source_dir="$HOME/$workspace"
    destination="${REMOTE}:${workspace}"

    log "--------------------------------------------------"
    log "Workspace: ${workspace}"
    log "Source: ${source_dir}"
    log "Destination: ${destination}"

    args=(
        copy
        "$source_dir"
        "$destination"
        --create-empty-src-dirs
        --checkers=4
        --transfers=2
        --stats=30s
        --stats-one-line
    )

    if [[ "$DRY_RUN" == true ]]; then
        args+=(--dry-run)
    fi

    if rclone "${args[@]}" "${EXCLUDES[@]}" \
        2>&1 | tee -a "$LOG_FILE"; then

        log "Workspace operation completed: ${workspace}"
    else
        OVERALL_STATUS="FAILED"
        log "ERROR: Workspace operation failed: ${workspace}"

        # Do not claim that all workspaces were backed up.
        break
    fi
done

# ----------------------------------------------------------
# STEP 6: Finish the report
# ----------------------------------------------------------

FINISH_TIME="$(date '+%Y-%m-%d %H:%M:%S %Z')"

{
    printf '\n'
    printf '%s\n' "=================================================="
    printf '%s\n' "KDCN CLOUD BACKUP REPORT"
    printf 'Version: %s\n' "$VERSION"
    printf 'Run ID: %s\n' "$RUN_ID"
    printf 'Started: %s\n' "$START_TIME"
    printf 'Finished: %s\n' "$FINISH_TIME"
    printf 'Remote: %s:\n' "$REMOTE"
    printf 'Mode: %s\n' "$([ "$DRY_RUN" = true ] && echo DRY-RUN || echo EXECUTE)"
    printf 'Result: %s\n' "$OVERALL_STATUS"
    printf '%s\n' "=================================================="
} | tee -a "$LOG_FILE"

# ----------------------------------------------------------
# STEP 7: Upload the report to cloud storage
# ----------------------------------------------------------

if [[ "$DRY_RUN" == true ]]; then
    log "DRY RUN: No project files were uploaded."
    log "DRY RUN: The report was not uploaded to Google Drive."
    log "Review the output before running with --execute."
    exit 0
fi

if [[ "$OVERALL_STATUS" != "SUCCESS" ]]; then
    log "Backup failed. Attempting to upload the failure report."

    if rclone mkdir "${REMOTE}:${LOG_DIR}" &&
       rclone copyto "$LOG_FILE" \
           "${REMOTE}:${LOG_DIR}/backup-${RUN_ID}.log"; then
        log "Failure report uploaded."
    else
        log "WARNING: Could not upload the failure report."
    fi

    exit 1
fi

log "Creating cloud log directory if needed."

rclone mkdir "${REMOTE}:${LOG_DIR}" ||
    fail "Could not create the cloud log directory."

log "Uploading timestamped backup report."

rclone copyto "$LOG_FILE" \
    "${REMOTE}:${LOG_DIR}/backup-${RUN_ID}.log" ||
    fail "Backup completed, but uploading the report failed."

log "Updating latest backup report."

rclone copyto "$LOG_FILE" \
    "${REMOTE}:${LOG_DIR}/backup-latest.log" ||
    fail "Could not update the latest backup report."

log "Cloud backup operations completed."
log "Log destination: ${REMOTE}:${LOG_DIR}/"
log "=================================================="

