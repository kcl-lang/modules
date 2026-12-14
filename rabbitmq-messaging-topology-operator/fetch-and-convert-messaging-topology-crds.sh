#!/usr/bin/env bash
#
# Fetch every CustomResourceDefinition under config/ in
# github.com/rabbitmq/messaging-topology-operator and convert each one into a
# KCL package (schema.k + kcl.mod) with `kcl import -m crd`.
#
# Usage:
#   scripts/fetch-and-convert-messaging-topology-crds.sh [--skip-existing] [--overwrite] [OUTPUT_DIR]
#
# Arguments:
#   --skip-existing  Keep existing definitions instead of replacing them
#   --overwrite      Replace existing definitions (default)
#   OUTPUT_DIR       Default: <project root>/kcl-modules
#
# Environment:
#   REF          Git ref to fetch (default: main)
#
# Output: OUTPUT_DIR/crd/*.yaml (sources) and OUTPUT_DIR/<CRD_version>/<plural>.k (KCL),
#         with OUTPUT_DIR/kcl.mod as the root package.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/crd-to-kcl.sh
source "$SCRIPT_DIR/lib/crd-to-kcl.sh"

crd_to_kcl_main messaging-topology-operator "$SCRIPT_DIR/.." "$@"
