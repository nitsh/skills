#!/usr/bin/env bash
# Portable installer for skills in this repository.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCOPE="project"
TARGET=""
METHOD="symlink"
DRY_RUN=0
FORCE=0
SELECTED=()
COMMAND=""

usage() {
  cat <<'EOF'
Usage:
  scripts/skills.sh list [--installed] [--target DIR]
  scripts/skills.sh install [--global|--project] [--skill NAME]... [--copy] [--dry-run] [--force] [--target DIR]
  scripts/skills.sh update  [--global|--project] [--skill NAME]... [--copy] [--dry-run] [--force] [--target DIR]
  scripts/skills.sh uninstall [--global|--project] [--skill NAME]... [--dry-run] [--target DIR]

Defaults:
  project scope, symlink method, all skills discovered under skills/.
  Existing conflicting installations are reported and left unchanged unless --force is set.
EOF
}

discover_skills() {
  local base name
  for base in "$ROOT/skills"; do
    [[ -d "$base" ]] || continue
    for dir in "$base"/*; do
      [[ -f "$dir/SKILL.md" ]] || continue
      name="$(basename "$dir")"
      printf '%s\t%s\n' "$name" "$dir"
    done
  done
}

default_target() {
  if [[ -n "$TARGET" ]]; then
    printf '%s\n' "$TARGET"
    return
  fi
  if [[ "$SCOPE" == "global" ]]; then
    printf '%s\n' "${HOME}/.agents/skills"
  else
    printf '%s\n' "$(pwd)/.agents/skills"
  fi
}

skill_source() {
  local wanted="$1" name path
  while IFS=$'\t' read -r name path; do
    if [[ "$name" == "$wanted" ]]; then
      printf '%s\n' "$path"
      return 0
    fi
  done < <(discover_skills)
  return 1
}

selected_or_all() {
  if [[ ${#SELECTED[@]} -gt 0 ]]; then
    printf '%s\n' "${SELECTED[@]}"
  else
    discover_skills | cut -f1
  fi
}

same_install() {
  local dest="$1" src="$2"
  if [[ -L "$dest" ]]; then
    [[ "$(readlink "$dest")" == "$src" ]]
    return
  fi
  if [[ -d "$dest" && "$METHOD" == "copy" ]]; then
    diff -rq "$src" "$dest" >/dev/null 2>&1
    return
  fi
  return 1
}

install_one() {
  local name="$1" dest_root="$2" src dest
  src="$(skill_source "$name")" || {
    echo "Unknown skill: $name" >&2
    return 1
  }
  dest="$dest_root/$name"

  if [[ -e "$dest" || -L "$dest" ]]; then
    if same_install "$dest" "$src"; then
      echo "unchanged $name"
      return 0
    fi
    if [[ "$FORCE" -ne 1 ]]; then
      echo "conflict $name at $dest (use --force to replace)" >&2
      return 2
    fi
    if [[ "$DRY_RUN" -eq 1 ]]; then
      echo "would replace $name"
      return 0
    fi
    rm -rf "$dest"
  fi

  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "would install $name -> $dest ($METHOD)"
    return 0
  fi

  mkdir -p "$dest_root"
  if [[ "$METHOD" == "copy" ]]; then
    cp -R "$src" "$dest"
  else
    ln -s "$src" "$dest"
  fi
  echo "installed $name"
}

uninstall_one() {
  local name="$1" dest_root="$2" dest src
  dest="$dest_root/$name"
  if [[ ! -e "$dest" && ! -L "$dest" ]]; then
    echo "absent $name"
    return 0
  fi
  src="$(skill_source "$name" || true)"
  if [[ -L "$dest" ]]; then
    if [[ -n "$src" && "$(readlink "$dest")" != "$src" && "$FORCE" -ne 1 ]]; then
      echo "conflict $name is a symlink to a different source (use --force to remove)" >&2
      return 2
    fi
  elif [[ -d "$dest" && -n "$src" ]]; then
    if ! diff -rq "$src" "$dest" >/dev/null 2>&1 && [[ "$FORCE" -ne 1 ]]; then
      echo "conflict $name differs from this repository (use --force to remove)" >&2
      return 2
    fi
  fi
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "would uninstall $name"
    return 0
  fi
  rm -rf "$dest"
  echo "uninstalled $name"
}

if [[ $# -eq 0 ]]; then
  usage
  exit 1
fi

COMMAND="$1"
shift

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global) SCOPE="global"; shift ;;
    --project) SCOPE="project"; shift ;;
    --target) TARGET="$2"; shift 2 ;;
    --skill) SELECTED+=("$2"); shift 2 ;;
    --copy) METHOD="copy"; shift ;;
    --symlink) METHOD="symlink"; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    --force) FORCE=1; shift ;;
    --installed) COMMAND="list-installed"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage; exit 1 ;;
  esac
done

DEST="$(default_target)"

case "$COMMAND" in
  list)
    discover_skills | awk -F '\t' '{print $1}'
    ;;
  list-installed)
    if [[ -d "$DEST" ]]; then
      find "$DEST" -mindepth 1 -maxdepth 1 \( -type d -o -type l \) -exec basename {} \; | sort
    fi
    ;;
  install|update)
    status=0
    while IFS= read -r name; do
      install_one "$name" "$DEST" || status=$?
    done < <(selected_or_all)
    exit "$status"
    ;;
  uninstall)
    status=0
    while IFS= read -r name; do
      uninstall_one "$name" "$DEST" || status=$?
    done < <(selected_or_all)
    exit "$status"
    ;;
  *)
    usage
    exit 1
    ;;
esac
