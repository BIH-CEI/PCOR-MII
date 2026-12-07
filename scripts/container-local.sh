#!/usr/bin/env bash
# Startet den Validierungs-Container lokal ohne Image-Build: baut die Pakete auf dem Host
# wie docker/Dockerfile und mountet sie in das HAPI-Basis-Image. Gedacht, wenn der Build
# nicht geht (z. B. Docker Hub langsam) oder für schnelle Iteration an application.yaml.
#
#   scripts/container-local.sh            starten (Port 8097) und container-checks.sh laufen lassen
#   scripts/container-local.sh --keep     danach laufen lassen
#
# Versionen kommen aus docker/Dockerfile (MII_PRO_VERSION, Abhängigkeiten, HAPI-Image).
set -euo pipefail
cd "$(dirname "$0")/.."
KEEP=${1:-}
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
HAPI=$(grep -m1 '^FROM hapiproject/hapi' docker/Dockerfile | awk '{print $2}')
PRO=$(grep -m1 '^ARG MII_PRO_VERSION=' docker/Dockerfile | cut -d= -f2)
DEPS=$(sed -n '/for p in/,/; do/p' docker/Dockerfile | grep -oE '[a-z0-9.]+/[0-9][A-Za-z0-9.-]*')

echo "SUSHI …"; sushi . --snapshot >/dev/null
mkdir -p "$W/build/package" "$W/packages/deps"
cp docker/pcor-mii-package.json "$W/build/package/package.json"
cp fsh-generated/resources/*.json "$W/build/package/"
(cd "$W/build" && tar -czf "$W/packages/pcor-mii.tgz" package/)
echo "MII PRO $PRO …"
curl -sfL "https://medizininformatik-initiative.github.io/kerndatensatzmodul-proms/$PRO/package.tgz" -o "$W/packages/mii-pro.tgz"
for p in $DEPS; do echo "  $p"; curl -sfL "https://packages2.fhir.org/packages/$p" -o "$W/packages/deps/$(echo "$p" | tr / -).tgz"; done

docker rm -f pcor-mii-local >/dev/null 2>&1 || true
docker run -d --name pcor-mii-local -p 8097:8080 \
  -e SPRING_CONFIG_LOCATION=/opt/hapi/application.yaml \
  -v "$W/packages:/opt/hapi/packages:ro" \
  -v "$PWD/docker/application.yaml:/opt/hapi/application.yaml:ro" \
  "$HAPI" >/dev/null
echo "Container pcor-mii-local ($HAPI) gestartet, warte …"
trap - EXIT   # Pakete müssen gemountet bleiben, solange der Container läuft
rc=0; scripts/container-checks.sh http://localhost:8097/fhir || rc=$?
if [ "$KEEP" != "--keep" ]; then docker rm -f pcor-mii-local >/dev/null; rm -rf "$W"; else echo "läuft weiter: http://localhost:8097/fhir (Pakete in $W)"; fi
exit $rc
