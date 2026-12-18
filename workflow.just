set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --justfile workflow.just --list

# Run a recipe from the project's Justfile in its development shell.
task recipe *args:
    @nix develop --command just --justfile Justfile -- "$@"

check: (task "check")

test: (task "test")

lint: (task "lint")

ci: (task "ci")

wasm: (task "wasm")

wit: (task "wit")

doc: (task "doc")
