# ─────────────────────────────────────────────────────────────────────────────
# PCOR-MII FHIR Server
#
# Multi-stage build:
#   1) sushi-build  → SUSHI compiles input/fsh → fsh-generated/resources/*.json
#   2) package-build → minimaler "Builder" baut PCOR-MII als NPM-Package tarball
#   3) hapi         → finale Runtime mit gemounteten MII PRO + PCOR-MII Packages
#
# Pre-loaded packages (im Build):
#   - de.medizininformatikinitiative.kerndatensatz.pros  (MII PRO-Modul, versionierte Publikation)
#   - Abhängigkeiten des PRO-Moduls (ISiK, Extensions, Basisprofil, MII Meta, CRMI, SDC),
#     nur für den Validator (STORE_ONLY), aus packages2.fhir.org
#   - pcor-mii                                           (lokal aus diesem Repo)
#
# Kein Cold-Start IG-Download, kein Terminology-Bootstrap zur Laufzeit.
# ─────────────────────────────────────────────────────────────────────────────

# ─── Stage 1: SUSHI Build ────────────────────────────────────────────────────
FROM node:20-slim AS sushi-build

WORKDIR /work

RUN npm install -g fsh-sushi

COPY sushi-config.yaml ./
COPY input/fsh ./input/fsh

RUN sushi . --snapshot

# ─── Stage 2: Package-Builder ────────────────────────────────────────────────
# Baut aus fsh-generated/resources/ ein NPM-konformes FHIR-Package-Tarball.
# Damit ist die PCOR-MII-Spec nicht von einer externen Registry abhängig.

FROM debian:bookworm-slim AS package-build

RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates jq && rm -rf /var/lib/apt/lists/*

WORKDIR /build

# Manifest für das lokale Package (HAPI braucht package.json mit name, version, canonical, fhirVersions)
COPY docker/pcor-mii-package.json /build/package/package.json

# Generierte FHIR-Ressourcen reinkopieren
COPY --from=sushi-build /work/fsh-generated/resources/ /build/package/

# .index.json wird von HAPI on-load erzeugt, aber wir können es vorberechnen
RUN cd /build/package && \
    jq -n --arg ts "$(date -u +%FT%TZ)" \
       '{"index-version":1, "date":$ts, "files": [inputs | {filename: input_filename, resourceType: .resourceType, id: .id, url: .url?, version: .version?}]}' \
       *.json > .index.json 2>/dev/null || true

# Tarball bauen (übliches NPM-Package-Format: alles unter package/ in tarball)
RUN cd /build && tar -czf /pcor-mii.tgz package/

# MII PRO aus der versionierten Publikation des Moduls ziehen (wie buildIG.yml),
# nicht von Simplifier. Die Version muss zu docker/application.yaml passen.
ARG MII_PRO_VERSION=2027.0.0-ballot.2
RUN curl -L --fail "https://medizininformatik-initiative.github.io/kerndatensatzmodul-proms/${MII_PRO_VERSION}/package.tgz" \
       -o /mii-pro.tgz

# Abhängigkeiten des PRO-Moduls, die der Validator für Profile und Extensions braucht
# (ISiK-Formulardaten, artifact-versionAlgorithm aus den Extensions, CRMI usw.).
# Quelle: HL7-Registry packages2.fhir.org. Versionen = package.json des PRO-Moduls.
RUN mkdir -p /deps && cd /deps && \
    for p in de.gematik.isik/6.0.0 \
             hl7.fhir.uv.extensions.r4/5.2.0 \
             de.basisprofil.r4/1.6.0 \
             de.medizininformatikinitiative.kerndatensatz.meta/2027.0.0-ballot \
             hl7.fhir.uv.crmi/2.0.0 \
             hl7.fhir.uv.sdc/4.0.0; do \
      curl -L --fail "https://packages2.fhir.org/packages/$p" -o "$(echo $p | tr / -).tgz"; \
    done

# ─── Stage 3: HAPI Runtime ───────────────────────────────────────────────────
FROM hapiproject/hapi:v8.12.0-1

# Pre-load: Packages in HAPI's package cache mount
COPY --from=package-build /pcor-mii.tgz   /opt/hapi/packages/pcor-mii.tgz
COPY --from=package-build /mii-pro.tgz    /opt/hapi/packages/mii-pro.tgz
COPY --from=package-build /deps/          /opt/hapi/packages/deps/

# HAPI-Konfig
COPY docker/application.yaml /opt/hapi/application.yaml

ENV SPRING_CONFIG_LOCATION=/opt/hapi/application.yaml

LABEL org.opencontainers.image.title="FHIR PCOR-MII Server"
LABEL org.opencontainers.image.description="HAPI FHIR Server with MII PRO + PCOR-MII pre-loaded"
LABEL org.opencontainers.image.source="https://github.com/BIH-CEI/PCOR-MII"
LABEL org.opencontainers.image.licenses="CC-BY-4.0"

EXPOSE 8080
