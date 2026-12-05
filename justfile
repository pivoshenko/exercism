default:
    @just --list

audit: audit-leaks
    @echo "no vulnerability scanner reads Gleam manifests"

audit-leaks:
    betterleaks git . --no-banner --redact

check: lint audit test

format:
    for dir in gleam/*/; do (cd "$dir" && gleam format) || exit 1; done

install:
    gleam --version

lint:
    for dir in gleam/*/; do (cd "$dir" && gleam format --check) || exit 1; done

refresh: install update format check

test:
    for dir in gleam/*/; do (cd "$dir" && gleam test) || exit 1; done

test-exercise EXERCISE:
    cd gleam/{{ EXERCISE }} && gleam test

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
