default:
    @just --list

check: lint audit test

refresh: install update format check

audit: audit-leaks

audit-leaks:
    betterleaks git . --no-banner --redact

format:
    for dir in gleam/*/; do (cd "$dir" && gleam format) || exit 1; done

install:
    gleam --version

lint:
    for dir in gleam/*/; do (cd "$dir" && gleam format --check) || exit 1; done

test:
    for dir in gleam/*/; do (cd "$dir" && gleam test) || exit 1; done

update:
    #!/usr/bin/env bash
    set -euo pipefail
    for dir in gleam/*/; do
        for attempt in 1 2 3; do
            (cd "$dir" && gleam deps update) && break
            [ "$attempt" -lt 3 ] || exit 1
            sleep 60
        done
    done
