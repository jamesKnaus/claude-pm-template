#!/bin/bash
# Quality gate: Check documentation freshness and completeness
# Runs as a quality check during /wrap-up

set -e

ISSUES=0

# Check NEXT.md exists and isn't empty
if [ ! -s "NEXT.md" ]; then
    echo "WARNING: NEXT.md is empty or missing"
    ISSUES=$((ISSUES + 1))
fi

# Check for completed items that should be archived
if grep -q "\[x\]" NEXT.md 2>/dev/null; then
    echo "WARNING: NEXT.md has completed items that should be archived"
    ISSUES=$((ISSUES + 1))
fi

# Check modules have README.md
for dir in modules/*/; do
    if [ -d "$dir" ] && [ ! -f "${dir}README.md" ]; then
        echo "WARNING: Module ${dir} missing README.md"
        ISSUES=$((ISSUES + 1))
    fi
done

# Check for stale PRDs (modified more than 30 days ago)
find modules -name "prd.md" -mtime +30 2>/dev/null | while read -r file; do
    echo "WARNING: Stale PRD: $file (>30 days old)"
    ISSUES=$((ISSUES + 1))
done

if [ $ISSUES -gt 0 ]; then
    echo ""
    echo "Found $ISSUES documentation issue(s). Consider addressing before closing session."
    exit 1
fi

echo "Documentation checks passed."
exit 0
