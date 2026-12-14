#!/usr/bin/env bash
#
# Shared implementation for the per-repo CRD scripts in scripts/. Sourced, not run.
#
# Fetches the config/ tree of one RabbitMQ GitHub repository, finds every complete
# CustomResourceDefinition in it, copies each source YAML to OUT_DIR/crd/, and
# converts it with `kcl import -m crd`. The resulting schemas go to
# OUT_DIR/<CRD_version>/<plural>.k, one KCL package per served version.

K8S_VERSION="1.31.2"      # published KCL k8s module the generated packages depend on
KCL_EDITION="v0.13.0"     # matches the installed kcl CLI (kcl version)
PKG_NAME="rabbitmq_crds"  # name of the root kcl.mod package in the output dir
SKIP_EXISTING=0          # 1 with --skip-existing: keep existing definitions instead of overwriting

# Logs go to stderr so `$(fetch_config ...)` only captures the returned path.
log() { printf '%s\n' "$*" >&2; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

# Sparse, shallow clone of just the config/ directory (blobs fetched on demand).
fetch_config() {
  local repo="$1"
  local dest="$WORK_DIR/$repo"
  log "==> Fetching $repo@$REF:config/"
  git clone --quiet --depth 1 --filter=blob:none --sparse \
    --branch "$REF" "https://github.com/rabbitmq/$repo.git" "$dest" \
    || die "failed to clone rabbitmq/$repo at ref '$REF'"
  git -C "$dest" sparse-checkout set config
  printf '%s\n' "$dest"
}

# The KCL package name is the CRD's spec.names.plural (e.g. "users", "rabbitmqclusters").
crd_plural() {
  awk '
    /^  names:/            { in_names = 1; next }
    in_names && /^  [^ ]/  { exit }
    in_names && /^    plural:/ { print $2; exit }
  ' "$1"
}

# The CRD's spec.names.kind (e.g. "User", "RabbitmqCluster").
crd_kind() {
  awk '
    /^  names:/            { in_names = 1; next }
    in_names && /^  [^ ]/  { exit }
    in_names && /^    kind:/ { print $2; exit }
  ' "$1"
}

# The CRD's single served version (e.g. "v1beta1"). Fails if there is not exactly one.
crd_version() {
  local versions count
  # Each entry under spec.versions is a list item; its `name:` key sits at the
  # item's key indentation, which may not be the first key of the item.
  versions="$(awk '
    function indent(s) { return match(s, /[^ ]/) - 1 }
    function take(l)   { if (l ~ /^name: /) { split(l, parts, " "); print parts[2] } }
    /^  versions:/ { in_versions = 1; next }
    in_versions && /^  [a-z]/ { exit }
    # Only list items at the first item indentation are versions; nested lists
    # (e.g. additionalPrinterColumns) are deeper and must not reset the match.
    in_versions && /^ *- / {
      if (item_dash == "") item_dash = indent($0)
      if (indent($0) == item_dash) {
        key_indent = item_dash + 2
        line = $0; sub(/^ *- /, "", line); take(line)
      }
      next
    }
    in_versions && /[^ ]/ && key_indent != "" && indent($0) == key_indent {
      line = $0; sub(/^ +/, "", line); take(line)
    }
  ' "$1")"
  count="$(printf '%s\n' "$versions" | grep -c . || true)"
  [ "$count" -eq 1 ] || { log "  ! expected exactly one version in $(basename "$1"), found $count"; return 1; }
  printf '%s\n' "$versions"
}

# Print every YAML file under config/ that is a complete CustomResourceDefinition,
# i.e. declares `kind: CustomResourceDefinition` and has spec.names.plural.
# Kustomize patches (cainjection_*, webhook_*) also declare the kind but are
# partial fragments, so they are skipped here.
find_crds() {
  local repo_dir="$1" file
  grep -rlE --include='*.yaml' --include='*.yml' \
    '^kind:[[:space:]]+CustomResourceDefinition[[:space:]]*$' \
    "$repo_dir/config" 2>/dev/null | sort | while IFS= read -r file; do
      if [ -n "$(crd_plural "$file")" ]; then
        printf '%s\n' "$file"
      else
        log "  - skipping kustomize patch $(basename "$file")"
      fi
    done || true
}

# Emit the stdin schema stream with its schema blocks in reverse order. Anything
# before the first `schema` line (the preamble) stays first.
reverse_schema_blocks() {
  awk '
    /^schema /   { n++ }
    { block[n] = block[n] $0 "\n" }
    END {
      printf "%s", block[0]
      for (i = n; i >= 1; i--) printf "%s", block[i]
    }
  '
}

# Write the single kcl.mod at the output root. Each <CRD_version>/ folder is a
# subpackage of it, so consumers depend on OUT_DIR once and import <name>.<version>.
write_root_mod() {
  cat >"$OUT_DIR/kcl.mod" <<EOF
[package]
name = "$PKG_NAME"
edition = "$KCL_EDITION"
version = "0.0.1"

[dependencies]
k8s = "$K8S_VERSION"
EOF
}

# Merge everything kcl import generated for one CRD into a single schema file at
# OUT_DIR/<version>/<plural>.k, with the vendored k8s/ tree dropped in favour of
# the published k8s module.
finalize_package() {
  local repo="$1" plural="$2" crd="$3"
  local pkg_dir="$WORK_DIR/import/$repo/$plural"
  local kind version version_dir merged tmp top_count dup

  [ -n "$(find "$pkg_dir" -name '*.k' -not -path "$pkg_dir/k8s/*" -print -quit)" ] \
    || { log "  ! no generated schemas found in $pkg_dir"; return 1; }

  kind="$(crd_kind "$crd")"
  [ -n "$kind" ] || { log "  ! cannot determine kind in $(basename "$crd")"; return 1; }

  version="$(crd_version "$crd")" || return 1
  version_dir="$OUT_DIR/$version"
  merged="$version_dir/$plural.k"
  tmp="$WORK_DIR/$repo-$plural.schema.k"

  {
    printf '"""\nGenerated from the %s %s CRD by ./lib/crd-to-kcl.sh.\nDO NOT EDIT: re-run `./fetch-and-convert-cliuster-operator-crds.sh .` to regenerate.\n"""\n' "$repo" "$plural"
    # De-duplicated imports from every generated file, then all schema bodies.
    find "$pkg_dir" -name '*.k' -not -path "$pkg_dir/k8s/*" -print0 \
      | xargs -0 grep -h '^import ' | sort -u || true
    echo
    find "$pkg_dir" -name '*.k' -not -path "$pkg_dir/k8s/*" -print0 \
      | sort -z | xargs -0 awk '
          # Each generated file opens with a """ docstring banner; drop it.
          FNR == 1 { state = ($0 == "\"\"\"") ? "banner" : "body" }
          state == "banner" { if (FNR > 1 && $0 == "\"\"\"") state = "body"; next }
          /^import /  { next }
          { print }
        ' \
      | sed -E "s/^schema ${kind}V[0-9][a-z0-9]*:/schema ${kind}:/" \
      | reverse_schema_blocks
  } | cat -s >"$tmp"

  # The top-level CRD schema must be unique after dropping its version suffix.
  top_count="$(grep -c "^schema ${kind}:" "$tmp" || true)"
  [ "$top_count" -eq 1 ] \
    || { log "  ! expected one top-level '${kind}' schema, found $top_count"; return 1; }

  # Other files in this version folder that already define the same top-level schema.
  dups="$(grep -l "^schema ${kind}:" "$version_dir"/*.k 2>/dev/null | grep -vxF "$merged" || true)"

  if [ "$SKIP_EXISTING" -eq 1 ] && { [ -f "$merged" ] || [ -n "$dups" ]; }; then
    log "  = kept existing $plural ($kind already defined; --skip-existing)"
    [ -f "$merged" ] && printf '%s\n' "$merged" >>"$MANIFEST_NEW"
    return 0
  fi

  # Default: overwrite. Remove stale definitions of the same schema, then write the new file.
  while IFS= read -r d; do
    [ -n "$d" ] || continue
    rm -f "$d"
    log "  - replaced stale definition in $(basename "$d")"
  done <<< "$dups"

  mkdir -p "$version_dir"
  mv "$tmp" "$merged"
  printf '%s\n' "$merged" >>"$MANIFEST_NEW"
}

convert_crd() {
  local repo="$1" crd="$2"
  local plural log_file
  plural="$(crd_plural "$crd")"
  [ -n "$plural" ] || { log "  ! cannot determine plural name in $(basename "$crd")"; return 1; }

  log_file="$WORK_DIR/$repo-$plural.log"
  if ! kcl import -m crd -f -o "$WORK_DIR/import/$repo" -p "$plural" "$crd" >"$log_file" 2>&1; then
    log "  ! kcl import failed for $(basename "$crd"):"
    tail -n 20 "$log_file" | sed 's/^/      /'
    return 1
  fi
  finalize_package "$repo" "$plural" "$crd" || return 1
  log "  + $repo/$plural  ($(basename "$crd"))"
}

# Delete what the previous run of this repo's script wrote, so removed CRDs don't
# linger. The manifest only lists this repo's files, so the other repo's are kept.
remove_previous_outputs() {
  local path
  [ -f "$MANIFEST_OLD" ] || return 0
  while IFS= read -r path; do
    [ -n "$path" ] && rm -f "$path"
  done <"$MANIFEST_OLD"
  find "$OUT_DIR" -mindepth 1 -maxdepth 1 -type d -empty -delete
}

# Entry point used by the per-repo scripts.
#   crd_to_kcl_main <repo> <project_root> [--skip-existing] [--overwrite] [OUTPUT_DIR]
crd_to_kcl_main() {
  local repo="$1" project_root="$2"
  local failures=0 total=0 repo_dir crds crd
  shift 2

  while [ $# -gt 0 ]; do
    case "$1" in
      --skip-existing) SKIP_EXISTING=1 ;;
      --overwrite)     SKIP_EXISTING=0 ;;
      --)              shift; break ;;
      -*)              die "unknown option: $1" ;;
      *)               break ;;
    esac
    shift
  done

  OUT_DIR="${1:-$project_root/kcl-modules}"
  REF="${REF:-main}"
  WORK_DIR="$(mktemp -d)"
  trap 'rm -rf "$WORK_DIR"' EXIT

  command -v git >/dev/null 2>&1 || die "'git' not found in PATH"
  command -v kcl >/dev/null 2>&1 || die "'kcl' not found in PATH"

  mkdir -p "$OUT_DIR/.manifests"
  MANIFEST_OLD="$OUT_DIR/.manifests/$repo.txt"
  MANIFEST_NEW="$WORK_DIR/manifest.txt"
  : >"$MANIFEST_NEW"

  # Overwrite mode regenerates this repo's files from scratch. Skip mode keeps
  # whatever is already in the output, so nothing from the previous run is deleted.
  [ "$SKIP_EXISTING" -eq 1 ] || remove_previous_outputs
  mkdir -p "$OUT_DIR/crd"
  write_root_mod

  repo_dir="$(fetch_config "$repo")"
  crds="$(find_crds "$repo_dir")"
  [ -n "$crds" ] || die "no CRDs found under $repo/config"

  log "==> Converting CRDs from $repo"
  while IFS= read -r crd; do
    [ -n "$crd" ] || continue
    total=$((total + 1))
    cp "$crd" "$OUT_DIR/crd/"
    printf '%s\n' "$OUT_DIR/crd/$(basename "$crd")" >>"$MANIFEST_NEW"
    convert_crd "$repo" "$crd" || failures=$((failures + 1))
  done <<< "$crds"

  mv "$MANIFEST_NEW" "$MANIFEST_OLD"

  log ""
  log "Converted $((total - failures))/$total $repo CRDs into $OUT_DIR"
  if [ "$failures" -gt 0 ]; then
    die "$failures conversion(s) failed"
  fi
}
