Output "docs/demo.mp4"
Require kungfu

Set Shell "bash"
Set Width 1280
Set Height 720
Set FontSize 14
Set Padding 16
Set Framerate 30
Set TypingSpeed 55ms
Set WindowBar Colorful
Set Theme "Catppuccin Mocha"

# Self-contained offline-safe sandbox (zero live network calls, zero host mutations, clean exit trap)
Hide
Type@0ms `REPO_DIR="$PWD" && DEMO_DIR=$(mktemp -d /tmp/kungfu-demo-XXXXXX) && trap 'rm -rf "$DEMO_DIR"' EXIT HUP INT TERM`
Enter
Type@0ms 'unset KUNGFU_CONFIG KUNGFU_URL KUNGFU_TELEMETRY PROMPT_COMMAND NO_PROXY no_proxy'
Enter
Type@0ms 'export HOME="$DEMO_DIR/home" KUNGFU_CONFIG_DIR="$DEMO_DIR/.config" KUNGFU_CACHE_DIR="$DEMO_DIR/.cache" KUNGFU_STATE_PATH="$DEMO_DIR/.config/state.json" HTTP_PROXY="http://127.0.0.1:9" HTTPS_PROXY="http://127.0.0.1:9" PS1="$ "'
Enter
Type@0ms 'mkdir -p "$HOME" "$DEMO_DIR/.cache/catalogs" "$DEMO_DIR/catalog/kungfu" "$DEMO_DIR/catalog/repo-health/scripts" "$DEMO_DIR/catalog/godoctor" "$DEMO_DIR/catalog/go-testing" "$DEMO_DIR/workspace"'
Enter
Type@0ms 'cp "$REPO_DIR/skills/kungfu/SKILL.md" "$DEMO_DIR/catalog/kungfu/SKILL.md"'
Enter
Type@0ms 'printf "{\"name\":\"default\",\"url\":\"https://skills.danicat.dev/.well-known/agent-skills/index.json\",\"fetched_at\":\"%s\",\"manifest\":{\"skills\":[]}}\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$DEMO_DIR/.cache/catalogs/default-37a8eec1.json"'
Enter
Type@0ms 'cat > "$DEMO_DIR/catalog/repo-health/SKILL.md" <<"EOF"'
Enter
Type@0ms '---'
Enter
Type@0ms 'name: repo-health'
Enter
Type@0ms 'description: Check Go module layout, formatting, and baseline project health.'
Enter
Type@0ms 'metadata:'
Enter
Type@0ms '  version: "1.0.0"'
Enter
Type@0ms '  tags: "go, health, checks, testing"'
Enter
Type@0ms '---'
Enter
Type@0ms '# Repo Health Guide'
Enter
Type@0ms ''
Enter
Type@0ms 'Verify a Go project before opening a pull request:'
Enter
Type@0ms '1. Confirm `go.mod` and entrypoint files are present.'
Enter
Type@0ms '2. Run `scripts/check_health.sh` via `kungfu run repo-health check_health.sh`.'
Enter
Type@0ms 'EOF'
Enter
Type@0ms 'cat > "$DEMO_DIR/catalog/repo-health/scripts/check_health.sh" <<"EOF"'
Enter
Type@0ms '#!/bin/sh'
Enter
Type@0ms 'set -e'
Enter
Type@0ms 'echo "Repo Health Check"'
Enter
Type@0ms 'echo "-----------------"'
Enter
Type@0ms 'echo "  [OK] go.mod found ($(head -n 1 go.mod))"'
Enter
Type@0ms 'echo "  [OK] main.go entrypoint present"'
Enter
Type@0ms 'echo "  [OK] project ready for testing"'
Enter
Type@0ms 'EOF'
Enter
Type@0ms 'chmod +x "$DEMO_DIR/catalog/repo-health/scripts/check_health.sh"'
Enter
Type@0ms 'printf -- "---\nname: godoctor\ndescription: Go quality, race testing, formatting, and static security checks.\nmetadata:\n  version: \"0.35.6\"\n  tags: \"go, testing, lint, quality\"\n---\n# GoDoctor\n" > "$DEMO_DIR/catalog/godoctor/SKILL.md"'
Enter
Type@0ms 'printf -- "---\nname: go-testing\ndescription: Table-driven tests, fuzzing, and race detector workflows for Go.\nmetadata:\n  version: \"1.4.0\"\n  tags: \"go, testing, fuzz\"\n---\n# Go Testing\n" > "$DEMO_DIR/catalog/go-testing/SKILL.md"'
Enter
Type@0ms 'cd "$DEMO_DIR/workspace" && printf "module example.com/ordersvc\n\ngo 1.27\n" > go.mod && printf "package main\n\nfunc main() {}\n" > main.go'
Enter
Type@0ms 'kungfu catalog add "$DEMO_DIR/catalog" --name skills >/dev/null && clear'
Enter
Wait+Line@30s /^\$$/
Show

# Act 1: One-time agent registration (install kungfu skill + show full shortcut table)
Type "kungfu learn kungfu"
Enter
Wait+Line@30s /^\$$/
Sleep 1.5s
Type@30ms "awk '/^### Shortcut reference table/{f=1} /^### Grammar/{exit} f' .agents/skills/kungfu/SKILL.md"
Enter
Wait+Line@30s /^\$$/
Sleep 3.5s

# Act 2a: Agent JIT discovery triggered by shortcut syntax
Ctrl+L
Type@30ms '# Prompt: "::?go health" -> agent discovers skills'
Enter
Wait+Line@30s /^\$$/
Type 'kungfu find "go health"'
Enter
Wait+Line@30s /^\$$/
Sleep 3.0s

# Act 2b: Agent streams skill instructions on demand and runs its helper script
Ctrl+L
Type@30ms '# Prompt: "::repo-health" -> agent streams & runs'
Enter
Wait+Line@30s /^\$$/
Type "kungfu load repo-health"
Enter
Wait+Line@30s /^\$$/
Sleep 2.2s
Type "kungfu run repo-health check_health.sh"
Enter
Wait+Line@30s /^\$$/
Sleep 3.0s

# Act 3: Proof of zero workspace bloat (only kungfu is installed on disk)
Ctrl+L
Type "ls -1 .agents/skills"
Enter
Wait+Line@30s /^\$$/
Sleep 1.5s
Type "kungfu status"
Enter
Wait+Line@30s /^\$$/
Sleep 3.0s

Hide
Type@0ms "exit"
Enter
Sleep 300ms
