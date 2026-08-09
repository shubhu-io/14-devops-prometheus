#!/usr/bin/env bash
# ==============================================================================
# Script: validate-config.sh
# Description: Validate Prometheus YAML rules syntax using promtool
# ==============================================================================

set -euo pipefail

if command -v promtool &>/dev/null; then
    echo "[INFO] Validating Prometheus configuration..."
    promtool check config config/prometheus.yml
    promtool check rules config/alert-rules.yml
    echo "[SUCCESS] Prometheus configuration valid."
else
    echo "[WARN] promtool binary not installed. Skipping syntax check."
fi
