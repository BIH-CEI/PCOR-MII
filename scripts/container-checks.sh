#!/usr/bin/env bash
# Prüft einen laufenden PCOR-MII-Validierungs-Container (CI-Smoke-Test und lokal identisch).
#
#   scripts/container-checks.sh [BASE_URL]      Default: http://localhost:8097/fhir
#
# Voraussetzung: fsh-generated/resources (SUSHI-Lauf) im Repo-Root; curl, jq.
# Prüft: Server erreichbar, PRO- und PCOR-MII-Questionnaires geladen, alle eigenen
# Beispielantworten per $validate ohne error/fatal, Negativprobe wird abgelehnt.
set -uo pipefail
B="${1:-http://localhost:8097/fhir}"
cd "$(dirname "$0")/.."
RES=fsh-generated/resources
fail=0
ok()  { echo "✓ $*"; }
bad() { echo "✗ $*"; fail=1; }

[ -d "$RES" ] || { bad "$RES fehlt — erst SUSHI laufen lassen"; exit 1; }

# 1. Erreichbar (bis 5 min warten)
for i in $(seq 1 60); do curl -sf "$B/metadata" >/dev/null && break; sleep 5; done
curl -sf "$B/metadata" >/dev/null && ok "Server erreichbar ($B)" || { bad "Server nicht erreichbar ($B)"; exit 1; }

# 2. Definitionen geladen (Questionnaires werden nach dem Start noch indiziert)
count() { curl -s "$B/Questionnaire?url=$1&_summary=count" | jq -r '.total // 0'; }
PRO=https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/Questionnaire/mii-qst-pro-promis-16
OWN=https://bih-cei.github.io/PCOR-MII/Questionnaire/PROMISGH
for i in $(seq 1 24); do [ "$(count $OWN)" -ge 1 ] && break; sleep 5; done
[ "$(count $PRO)" -ge 1 ] && ok "PROMIS-16 (MII PRO) geladen" || bad "PROMIS-16 (MII PRO) fehlt"
[ "$(count $OWN)" -ge 1 ] && ok "PROMISGH (PCOR-MII) geladen" || bad "PROMISGH (PCOR-MII) fehlt"
r=$(curl -s "$B/Questionnaire?url:below=https://bih-cei.github.io/PCOR-MII/&_count=100&_elements=url")
want=$(ls "$RES"/Questionnaire-*.json 2>/dev/null | wc -l | tr -d ' ')
if [ "$(echo "$r" | jq -r .resourceType)" = Bundle ]; then
  got=$(echo "$r" | jq '.entry | length')
  [ "$got" = "$want" ] && ok "alle $want PCOR-MII-Questionnaires geladen" \
    || bad "$got von $want PCOR-MII-Questionnaires geladen (draft-Ressourcen übernimmt HAPI nicht)"
else
  bad "Suche über PCOR-MII-Questionnaires scheitert: $(echo "$r" | jq -r '.issue[0].diagnostics' | cut -c1-150)"
fi

# 3. Beispielantworten validieren
n=0; nerr=0
for f in "$RES"/QuestionnaireResponse-*.json; do
  n=$((n+1))
  out=$(curl -s -X POST "$B/QuestionnaireResponse/\$validate" -H "Content-Type: application/fhir+json" --data-binary @"$f")
  e=$(echo "$out" | jq '[.issue[]? | select(.severity=="error" or .severity=="fatal")] | length')
  if [ "$e" != 0 ]; then
    nerr=$((nerr+1)); echo "  $(basename "$f" .json): $e Fehler"
    echo "$out" | jq -r '.issue[] | select(.severity=="error" or .severity=="fatal") | "    \(.diagnostics)"' | cut -c1-200 | sort -u | head -3
  fi
done
[ "$nerr" = 0 ] && ok "$n Beispielantworten ohne Fehler" || bad "$nerr von $n Beispielantworten mit Fehlern"

# 4. Negativprobe: falscher Code und unbekannte linkId müssen auffallen
neg=$(jq '.item[0].answer[0].valueCoding.code="LA9999-9" | .item[1].linkId="Global99"' "$RES/QuestionnaireResponse-PROMISGHResponse.json" \
  | curl -s -X POST "$B/QuestionnaireResponse/\$validate" -H "Content-Type: application/fhir+json" --data-binary @- \
  | jq '[.issue[]? | select(.severity=="error")] | length')
[ "$neg" -ge 2 ] && ok "Negativprobe abgelehnt ($neg Fehler)" || bad "Negativprobe nicht erkannt ($neg Fehler statt ≥ 2)"

exit $fail
