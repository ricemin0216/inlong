#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "inlong: JDK 8, targeted manager-pojo test"
mvn -B -ntp -pl inlong-manager/manager-pojo -am test -Dtest=MySQLSinkDTOTest -DfailIfNoTests=false
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
