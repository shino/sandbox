#!/usr/bin/env bash
# usage: report.sh <case> <expected `go version` prefix>
# Appends one row to the job summary and records OK/NG for the final check.
set -euo pipefail
case_name=$1
want=$2
tc=$(go env GOTOOLCHAIN)
exp=$(go env GOEXPERIMENT)
ver=$(go version | awk '{print $3}')
if [[ "$ver" == "$want"* ]]; then res=OK; else res=NG; fi
echo "| ${case_name} | ${tc} | ${exp:-(none)} | ${ver} | ${want}* | ${res} |" | tee -a "$GITHUB_STEP_SUMMARY"
echo "${case_name}: ${res}" >> "${RUNNER_TEMP}/go-env-precedence.results"
