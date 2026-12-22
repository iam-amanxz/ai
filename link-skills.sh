#!/usr/bin/env bash
# Symlink every skill in ./skills into the global skills directory.
# Works from any working directory: paths resolve from this script's location.
#
#   ./link-skills.sh            link all skills
#   ./link-skills.sh --dry-run  show what would change
#
# Safe by design:
#   - an existing symlink is repointed to this repo (handles the repo moving)
#   - a real file or directory in the way is never touched; it is reported and skipped
#   - dangling symlinks in the global dir are left alone, only listed
set -euo pipefail

DRY_RUN=0
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=1

# Resolve this script's real directory, following symlinks to the script itself.
src="${BASH_SOURCE[0]}"
while [[ -L "$src" ]]; do
    dir="$(cd -P "$(dirname "$src")" && pwd)"
    src="$(readlink "$src")"
    [[ "$src" != /* ]] && src="$dir/$src"
done
REPO_DIR="$(cd -P "$(dirname "$src")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"
SKILLS_DST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

run() {
    if ((DRY_RUN)); then echo "  [dry-run] $*"; else "$@"; fi
}

[[ -d "$SKILLS_SRC" ]] || { echo "No skills directory at $SKILLS_SRC" >&2; exit 1; }
run mkdir -p "$SKILLS_DST"

linked=0 updated=0 unchanged=0 skipped=0
for skill_dir in "$SKILLS_SRC"/*/; do
    skill_dir="${skill_dir%/}"
    name="$(basename "$skill_dir")"
    [[ -f "$skill_dir/SKILL.md" ]] || continue
    target="$SKILLS_DST/$name"

    if [[ -L "$target" ]]; then
        current="$(readlink "$target")"
        if [[ "$current" == "$skill_dir" ]]; then
            unchanged=$((unchanged + 1))
            continue
        fi
        echo "repoint  $name: $current -> $skill_dir"
        run ln -sfn "$skill_dir" "$target"
        updated=$((updated + 1))
    elif [[ -e "$target" ]]; then
        echo "SKIP     $name: $target is a real file/directory, not a symlink (left untouched)"
        skipped=$((skipped + 1))
    else
        echo "link     $name -> $skill_dir"
        run ln -s "$skill_dir" "$target"
        linked=$((linked + 1))
    fi
done

echo
echo "Linked $linked, repointed $updated, unchanged $unchanged, skipped $skipped  ($SKILLS_DST)"

# Report broken links so a stale setup is visible, without deleting anything.
dangling=()
for link in "$SKILLS_DST"/*; do
    [[ -L "$link" && ! -e "$link" ]] && dangling+=("$link -> $(readlink "$link")")
done
if ((${#dangling[@]})); then
    echo
    echo "Dangling symlinks in $SKILLS_DST (not removed):"
    printf '  %s\n' "${dangling[@]}"
fi
