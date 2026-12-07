#!/usr/bin/env bash
# docs-scaffold: lay down a docs/ tree from templates. Additive only; never overwrites.
# Compatible with macOS bash 3.2. Requires perl (preinstalled on macOS/Linux).
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TPL="$SKILL_DIR/templates"
MANIFEST="$TPL/manifest.tsv"

usage() {
    cat <<'EOF'
Usage:
  scaffold.sh [--root DIR] [--docs-dir docs] --tier core|launch|full [--project NAME] [--owner NAME] [--dry-run]
  scaffold.sh [--root DIR] --add KIND --title "Title" [--owner NAME] [--dry-run]
  scaffold.sh [--root DIR] --index
  scaffold.sh [--root DIR] --list

Kinds for --add: adr usecase prd story plan runbook incident context flow retro

Defaults: --root = git toplevel or cwd; --project = package.json name or dir name;
          --owner = git user.name; --docs-dir = docs
Existing files are never overwritten; they are reported as "skip".
EOF
}

ROOT="" DOCS="docs" TIER="" PROJECT="" OWNER="" DRY=0 MODE="scaffold" KIND="" TITLE=""
while [ $# -gt 0 ]; do
    case "$1" in
        --root) ROOT="$2"; shift 2 ;;
        --docs-dir) DOCS="$2"; shift 2 ;;
        --tier) TIER="$2"; shift 2 ;;
        --project) PROJECT="$2"; shift 2 ;;
        --owner) OWNER="$2"; shift 2 ;;
        --dry-run) DRY=1; shift ;;
        --index) MODE="index"; shift ;;
        --list) MODE="list"; shift ;;
        --add) MODE="add"; KIND="$2"; shift 2 ;;
        --title) TITLE="$2"; shift 2 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "unknown argument: $1" >&2; usage >&2; exit 2 ;;
    esac
done

[ -n "$ROOT" ] || ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
ROOT="$(cd "$ROOT" && pwd)"
DOCS_ABS="$ROOT/$DOCS"
DATE="$(date +%Y-%m-%d)"
if [ -z "$PROJECT" ]; then
    if [ -f "$ROOT/package.json" ]; then
        PROJECT="$(perl -ne 'if (/"name"\s*:\s*"([^"]+)"/) { print $1; exit }' "$ROOT/package.json")"
    fi
    [ -n "$PROJECT" ] || PROJECT="$(basename "$ROOT")"
fi
OWNER_GIVEN=0; [ -n "$OWNER" ] && OWNER_GIVEN=1
[ -n "$OWNER" ] || OWNER="$(git -C "$ROOT" config user.name 2>/dev/null || true)"
[ -n "$OWNER" ] || OWNER="unassigned"

tier_rank() { case "$1" in core) echo 1 ;; launch) echo 2 ;; full) echo 3 ;; *) echo 0 ;; esac; }

# render SRC DEST [full]: substitute placeholders. Without "full", files named
# _template.md keep {{DATE}} and {{TITLE}} so they stay reusable templates.
render() {
    local src="$1" dest="$2" mode="${3:-}"
    local keep=0
    [ "$mode" != "full" ] && [ "$(basename "$src")" = "_template.md" ] && keep=1
    mkdir -p "$(dirname "$dest")"
    # Titles land inside a double-quoted YAML string; swap " for ' to keep it valid.
    local dq='"' sq="'"
    P="$PROJECT" O="$OWNER" D="$DATE" T="${TITLE//$dq/$sq}" K="$keep" perl -pe '
        s/\{\{PROJECT\}\}/$ENV{P}/g;
        s/\{\{OWNER\}\}/$ENV{O}/g;
        if (!$ENV{K}) { s/\{\{DATE\}\}/$ENV{D}/g; s/\{\{TITLE\}\}/$ENV{T}/g; }
    ' "$src" > "$dest"
}

dest_for() { # manifest path -> absolute destination
    case "$1" in
        _root/*) echo "$ROOT/${1#_root/}" ;;
        docs/*) echo "$DOCS_ABS/${1#docs/}" ;;
    esac
}

rel() { echo "${1#$ROOT/}"; }

write_index() {
    local readme="$DOCS_ABS/README.md"
    if [ "$DRY" -eq 1 ]; then echo "index: would refresh $(rel "$readme")"; return; fi
    [ -f "$readme" ] || { echo "index: $(rel "$readme") missing; skipped"; return; }
    if ! grep -q '<!-- index:start -->' "$readme"; then
        echo "index: no <!-- index:start --> / <!-- index:end --> markers in $(rel "$readme"); skipped"
        return
    fi
    local table
    table="$(
        echo "| Doc | Title | Status | Updated |"
        echo "|---|---|---|---|"
        find "$DOCS_ABS" -type f -name '*.md' ! -name '_template.md' ! -path "$readme" | LC_ALL=C sort | while read -r f; do
            r="${f#$DOCS_ABS/}"
            perl -e '
                my ($f, $r) = @ARGV; open my $h, "<", $f or exit;
                my ($in, %m) = (0);
                while (<$h>) {
                    if ($. == 1) { last unless /^---\s*$/; $in = 1; next }
                    last if /^---\s*$/;
                    $m{$1} = $2 if /^(title|status|updated):\s*"?(.*?)"?\s*$/;
                }
                printf "| [%s](%s) | %s | %s | %s |\n", $r, $r, $m{title} // "", $m{status} // "", $m{updated} // "";
            ' "$f" "$r"
        done
    )"
    if [ "$DRY" -eq 1 ]; then echo "index: would update $(rel "$readme")"; return; fi
    TABLE="$table" perl -0 -i -pe 's/(<!-- index:start -->\n).*?(<!-- index:end -->)/$1$ENV{TABLE}\n$2/s' "$readme"
    echo "index: updated $(rel "$readme")"
}

do_scaffold() {
    local want; want="$(tier_rank "$TIER")"
    [ "$want" -gt 0 ] || { echo "--tier must be core, launch or full" >&2; exit 2; }
    local created=0 skipped=0
    echo "root: $ROOT  docs: $DOCS  tier: $TIER  project: $PROJECT  owner: $OWNER$( [ $DRY -eq 1 ] && echo '  (dry run)')"
    while IFS=$'\t' read -r tier path; do
        case "$tier" in ''|\#*) continue ;; esac
        [ "$(tier_rank "$tier")" -le "$want" ] || continue
        dest="$(dest_for "$path")"
        if [ -e "$dest" ]; then
            echo "  skip    $(rel "$dest")"; skipped=$((skipped + 1))
        else
            [ "$DRY" -eq 1 ] || render "$TPL/$path" "$dest"
            echo "  create  $(rel "$dest")"; created=$((created + 1))
        fi
    done < "$MANIFEST"
    echo "created: $created  skipped (already exist): $skipped"
    write_index
}

slugify() { echo "$1" | perl -pe '$_ = lc; s/[^a-z0-9]+/-/g; s/^-+|-+$//g; $_ = substr($_, 0, 60); s/-+$//'; }

do_add() {
    [ -n "$TITLE" ] || { echo "--add needs --title" >&2; exit 2; }
    local dir prefix width style
    case "$KIND" in
        adr)      dir="04-architecture/adr";  prefix="";      width=4; style=num ;;
        usecase)  dir="01-product/usecases";  prefix="UC-";   width=3; style=num ;;
        prd)      dir="01-product/prds";      prefix="PRD-";  width=3; style=num ;;
        story)    dir="01-product/stories";   prefix="ST-";   width=3; style=num ;;
        plan)     dir="05-engineering/plans"; prefix="PLAN-"; width=3; style=num ;;
        incident) dir="06-operations/incidents"; style=date ;;
        retro)    dir="09-ledgers/retros";    style=date ;;
        runbook)  dir="06-operations/runbooks"; style=slug ;;
        context)  dir="02-domain/contexts";   style=slug ;;
        flow)     dir="03-design/flows";      style=slug ;;
        *) echo "unknown kind: $KIND" >&2; exit 2 ;;
    esac
    local target_dir="$DOCS_ABS/$dir"
    # Prefer the repo's own (possibly customised) template.
    local src="$target_dir/_template.md"
    [ -f "$src" ] || src="$TPL/docs/$dir/_template.md"
    local slug; slug="$(slugify "$TITLE")"
    local name id=""
    case "$style" in
        num)
            local max=0 n
            if [ -d "$target_dir" ]; then
                for f in "$target_dir"/*.md; do
                    [ -e "$f" ] || continue
                    n="$(basename "$f" | perl -ne "print \$1+0 if /^\Q$prefix\E(\d+)-/")"
                    [ -n "$n" ] && [ "$n" -gt "$max" ] && max="$n"
                done
            fi
            id="$(printf "%s%0${width}d" "$prefix" $((max + 1)))"
            name="$id-$slug.md" ;;
        date) name="$DATE-$slug.md" ;;
        slug) name="$slug.md" ;;
    esac
    local dest="$target_dir/$name"
    [ -e "$dest" ] && { echo "exists: $(rel "$dest")" >&2; exit 1; }
    if [ "$DRY" -eq 1 ]; then echo "would create $(rel "$dest")"; return; fi
    render "$src" "$dest" full
    if [ -n "$id" ]; then
        # Replace the NNN/NNNN placeholder in the title and heading with the real ID.
        local num="${id#$prefix}"
        N="$num" perl -i -pe 's/\b(ADR|UC|PRD|ST|PLAN)-N{3,4}\b/$1-$ENV{N}/g' "$dest"
    fi
    # A repo-local template already has the scaffold-time owner baked in; honour --owner.
    if [ "$OWNER_GIVEN" -eq 1 ]; then
        O="$OWNER" perl -i -pe 's/^owner: .*$/owner: $ENV{O}/ if $. <= 6' "$dest"
    fi
    echo "created $(rel "$dest")"
    write_index
}

do_list() {
    printf "%-7s %-8s %s\n" TIER STATE PATH
    while IFS=$'\t' read -r tier path; do
        case "$tier" in ''|\#*) continue ;; esac
        dest="$(dest_for "$path")"
        state=missing; [ -e "$dest" ] && state=present
        printf "%-7s %-8s %s\n" "$tier" "$state" "$(rel "$dest")"
    done < "$MANIFEST"
}

case "$MODE" in
    scaffold) [ -n "$TIER" ] || { usage >&2; exit 2; }; do_scaffold ;;
    add) do_add ;;
    index) write_index ;;
    list) do_list ;;
esac
