#!/usr/bin/env bash
# bootstrap.sh — Deploy PM Skills for OpenCode in any new project directory
#
# USAGE:
#   # One-liner from the fork (no git required):
#   curl -fsSL https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/main/bootstrap.sh | bash
#
#   # With options:
#   bash bootstrap.sh --dir /path/to/project --preset full
#   bash bootstrap.sh --preset minimal --force
#
# OPTIONS:
#   --dir <path>    Target directory (default: current directory)
#   --preset <name> core | full | minimal  (default: core)
#   --force         Overwrite existing files
#   --no-banner     Suppress output banner
#
# Source: https://github.com/dzentec/Product-Manager-Skills-OCODE
# License: CC BY-NC-SA 4.0

set -euo pipefail

# ─── Config ───────────────────────────────────────────────────────────────────

FORK_REPO="https://github.com/dzentec/Product-Manager-Skills-OCODE"
RAW_BASE="https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/opencode"

CORE_SKILLS=(
  "discovery-interview-prep"
  "problem-framing-canvas"
  "prioritization-advisor"
  "pol-probe-advisor"
  "opportunity-solution-tree"
  "jobs-to-be-done"
  "user-story"
  "prd-development"
  "altitude-horizon-framework"
)

COMMANDS=(
  "discover"
  "strategy"
  "write-prd"
  "plan-roadmap"
  "prioritize"
  "leadership-transition"
  "pm-help"
)

# ─── Args ─────────────────────────────────────────────────────────────────────

TARGET_DIR="."
PRESET="core"
FORCE=false
NO_BANNER=false

while [[ $# -gt 0 ]]; do
  case $1 in
    --dir)      TARGET_DIR="$2"; shift 2 ;;
    --preset)   PRESET="$2"; shift 2 ;;
    --force)    FORCE=true; shift ;;
    --no-banner) NO_BANNER=true; shift ;;
    *) echo "Unknown argument: $1"; exit 1 ;;
  esac
done

mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

# ─── Helpers ──────────────────────────────────────────────────────────────────

cyan='\033[0;36m'; green='\033[0;32m'; gray='\033[0;37m'
yellow='\033[0;33m'; white='\033[1;37m'; reset='\033[0m'

step()  { echo -e "  ${cyan}→${reset} $1"; }
ok()    { echo -e "  ${green}✓${reset} $1"; }
skip()  { echo -e "  ${gray}~${reset} $1"; }
warn()  { echo -e "  ${yellow}⚠${reset} $1"; }

download() {
  local url="$1" dest="$2"
  if [[ -f "$dest" ]] && [[ "$FORCE" == "false" ]]; then
    skip "Already exists: $(basename "$dest")"
    return
  fi
  if curl -fsSL "$url" -o "$dest" 2>/dev/null; then
    ok "Downloaded: $(basename "$dest")"
  else
    warn "Could not download $url — skipping."
  fi
}

ensure_dir() { mkdir -p "$1"; }

# ─── Banner ───────────────────────────────────────────────────────────────────

if [[ "$NO_BANNER" == "false" ]]; then
  echo ""
  echo -e "${cyan}┌──────────────────────────────────────────────────────────┐${reset}"
  echo -e "${cyan}│  PM Skills → OpenCode Bootstrap                          │${reset}"
  echo -e "${cyan}│  Source: github.com/dzentec/Product-Manager-Skills-OCODE │${reset}"
  echo -e "${cyan}└──────────────────────────────────────────────────────────┘${reset}"
  echo ""
  echo -e "  ${white}Target :${reset} $TARGET_DIR"
  echo -e "  ${white}Preset :${reset} $PRESET"
  echo -e "  ${white}Force  :${reset} $FORCE"
  echo ""
fi

# ─── Prerequisites ────────────────────────────────────────────────────────────

echo -e "${white}Checking prerequisites...${reset}"

if ! curl -fsS --head "https://raw.githubusercontent.com" > /dev/null 2>&1; then
  echo "✗ No internet connection. Cannot fetch files from GitHub."
  exit 1
fi
ok "Internet connection OK"

if [[ "$PRESET" == "full" ]] && ! command -v git &>/dev/null; then
  echo "✗ Git is required for the 'full' preset. Install git or use --preset core."
  exit 1
fi

# ─── Step 1: Root files ───────────────────────────────────────────────────────

echo ""
echo -e "${white}Step 1/5  Root files${reset}"

for f in "AGENTS.md" "README.md" "START_HERE.md" ".gitignore"; do
  download "$RAW_BASE/$f" "$TARGET_DIR/$f"
done

# ─── Step 2: Commands ─────────────────────────────────────────────────────────

echo ""
echo -e "${white}Step 2/5  Slash commands (.opencode/commands/)${reset}"

ensure_dir "$TARGET_DIR/.opencode/commands"
for cmd in "${COMMANDS[@]}"; do
  download "$RAW_BASE/.opencode/commands/$cmd.md" \
           "$TARGET_DIR/.opencode/commands/$cmd.md"
done

# ─── Step 3: Skills index ────────────────────────────────────────────────────

echo ""
echo -e "${white}Step 3/5  Skills index (.opencode/skills/pm-core/)${reset}"

ensure_dir "$TARGET_DIR/.opencode/skills/pm-core"
download "$RAW_BASE/.opencode/skills/pm-core/index.md" \
         "$TARGET_DIR/.opencode/skills/pm-core/index.md"

# ─── Step 4: Skill files ─────────────────────────────────────────────────────

echo ""
echo -e "${white}Step 4/5  Skills ($PRESET preset)${reset}"

ensure_dir "$TARGET_DIR/skills"

case "$PRESET" in
  minimal)
    skip "Skipping skill files (minimal preset)"
    ;;

  core)
    for skill in "${CORE_SKILLS[@]}"; do
      ensure_dir "$TARGET_DIR/skills/$skill"
      download "$RAW_BASE/skills/$skill/SKILL.md" \
               "$TARGET_DIR/skills/$skill/SKILL.md"
    done
    ;;

  full)
    step "Cloning full skill library from fork..."
    TMP_DIR=$(mktemp -d)
    trap "rm -rf $TMP_DIR" EXIT
    git clone --depth 1 --quiet "$FORK_REPO" "$TMP_DIR"
    if [[ -d "$TMP_DIR/skills" ]]; then
      for skill_dir in "$TMP_DIR/skills"/*/; do
        skill_name=$(basename "$skill_dir")
        dest="$TARGET_DIR/skills/$skill_name"
        if [[ -d "$dest" ]] && [[ "$FORCE" == "false" ]]; then
          skip "Already exists: $skill_name"
        else
          cp -r "$skill_dir" "$dest"
          ok "Copied: $skill_name"
        fi
      done
    fi
    ;;
esac

# ─── Step 5: Catalog + docs ───────────────────────────────────────────────────

echo ""
echo -e "${white}Step 5/5  Catalog & docs${reset}"

ensure_dir "$TARGET_DIR/catalog"
download "$RAW_BASE/catalog/skills-by-type.md" "$TARGET_DIR/catalog/skills-by-type.md"
download "$RAW_BASE/catalog/commands.md"        "$TARGET_DIR/catalog/commands.md"

ensure_dir "$TARGET_DIR/docs"
download "$RAW_BASE/docs/Using PM Skills with OpenCode.md" \
         "$TARGET_DIR/docs/Using PM Skills with OpenCode.md"

# ─── Done ─────────────────────────────────────────────────────────────────────

echo ""
echo -e "${green}┌──────────────────────────────────────────────────────────┐${reset}"
echo -e "${green}│  ✓ PM Skills deployed successfully!                      │${reset}"
echo -e "${green}└──────────────────────────────────────────────────────────┘${reset}"
echo ""
echo -e "  ${white}Next steps:${reset}"
echo ""
echo "    1. Open in OpenCode:"
echo "       cd \"$TARGET_DIR\""
echo "       opencode"
echo ""
echo "    2. Run your first command:"
echo "       /pm-help   ← find the right skill for your situation"
echo "       /discover  ← start product discovery"
echo ""

if [[ "$PRESET" != "full" ]]; then
  echo "    3. Want all 47 skills locally?"
  echo "       bash bootstrap.sh --preset full"
  echo ""
fi

echo -e "  ${gray}Docs: $TARGET_DIR/docs/Using PM Skills with OpenCode.md${reset}"
echo -e "  ${gray}Repo: $FORK_REPO${reset}"
echo ""
