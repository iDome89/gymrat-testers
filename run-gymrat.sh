#!/usr/bin/env bash
# Starts a GymRat test run (full scan: ANDROID=tomas,kasia,lukas,marco,dan IOS=claire,sofia,helga,emma,zsofi BRIEF=briefs/gymrat-full.md) on the prebuilt apps (built from GymRat main
# and uploaded to the private app repo's release "qa-testers-build"). Then: bash scripts/collect.sh <run id>
set -euo pipefail
REL=qa-testers-build
DL="gh release download $REL -R GymRat-app/gymrat_v2_app --clobber"
gh workflow run agent-testers.yml \
  -f app_id=com.sudetechstudio.gymrat \
  -f model="${MODEL:-claude-opus-5-6}" \
  -f brief="${BRIEF:-briefs/gymrat.md}" \
  -f android_personas="${ANDROID:-tomas,marco}" \
  -f ios_personas="${IOS:-jake,helga}" \
  -f android_build="$DL -p gymrat-x86_64.apk" -f apk_path=gymrat-x86_64.apk \
  -f ios_build="$DL -p GymRat-sim.tgz && tar xzf GymRat-sim.tgz" -f ios_app_path=GymRat.app \
  -f block_hosts="app.posthog.com eu.i.posthog.com us.i.posthog.com ingest.sentry.io ingest.de.sentry.io ingest.us.sentry.io"
sleep 5
gh run list --workflow agent-testers.yml -L 1
