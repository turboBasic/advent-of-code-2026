default:
    @just --list

# cspell:ignore PYTHONPATH Sdeps
lint: deps
    prek run --all-files

# Run a day's solution by number
day number language="groovy" *args:
    @day="day$(printf '%02s' "{{ number }}" | tr ' ' 0)"; cd "$day" && ./run.sh "{{ language }}" {{ args }}

deps:
    npm ci --prefer-offline --no-audit --no-fund

test:
    @for day in day[0-9][0-9]; do \
        [ -x "$day/test.sh" ] || continue; \
        (cd "$day" && ./test.sh) || exit; \
    done

fmt:
    mise run engine:fmt
