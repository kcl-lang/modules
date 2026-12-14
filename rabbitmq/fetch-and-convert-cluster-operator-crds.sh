#!/usr/bin/env bash
#
# Fetch every CustomResourceDefinition under config/ in
# github.com/rabbitmq/cluster-operator and convert each one into a KCL package
# (schema.k + kcl.mod) with `kcl import -m crd`.
#
# Usage:
#   scripts/fetch-and-convert-cluster-operator-crds.sh [OUTPUT_DIR]
#
# Arguments:
#   OUTPUT_DIR   Default: <project root>/kcl-modules
#
# Environment:
#   REF          Git ref to fetch (default: main)
#
# Output: OUTPUT_DIR/cluster-operator/<plural>/

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/crd-to-kcl.sh
source "$SCRIPT_DIR/lib/crd-to-kcl.sh"

crd_to_kcl_main cluster-operator "$SCRIPT_DIR/.." "$@"
