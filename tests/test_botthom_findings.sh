#!/usr/bin/env bash
# test_botthom_findings.sh
#
# Checks the Bot'Thom Code risks Findings of issue #2:
# the 3 real shellcheck Findings (SC1089, a function header without "()")
# do not come back, and bash can parse each of the 3 scripts.
#
# Usage: bash tests/test_botthom_findings.sh
# Needs: shellcheck. Prints one PASS or FAIL line per check.
#
# Stephane Plaisance - VIB Nucleomics Core - 2026-12-19 v1.0

set -u

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "${repo}" || exit 2

if ! command -v shellcheck >/dev/null 2>&1; then
  echo "shellcheck is not installed" >&2
  exit 2
fi

fails=0

files=(
  scripts/bcftools_call-variants.sh
  scripts/varscan2-mpileup2cns_call-variants.sh
  scripts/varscan2-mpileup2cns_call-variants_parallel.sh
)

for f in "${files[@]}"; do
  n=$(shellcheck -f gcc "${f}" 2>/dev/null | grep -c "\[SC1089\]$")
  if [ "${n}" -eq 0 ]; then
    echo "PASS SC1089 ${f} (0 places)"
  else
    echo "FAIL SC1089 ${f}: want 0 places, got ${n}"
    fails=$((fails + 1))
  fi
  if bash -n "${f}" 2>/dev/null; then
    echo "PASS bash -n ${f}"
  else
    echo "FAIL bash -n ${f}: syntax error"
    fails=$((fails + 1))
  fi
done

if [ "${fails}" -eq 0 ]; then
  echo "All checks passed."
else
  echo "${fails} check(s) failed."
  exit 1
fi
