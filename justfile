default:
    @just --list

# cspell:ignore PYTHONPATH Sdeps
lint: deps
    prek run --all-files

# Run a day's solution by number
day number language="default" *args:
    @day="day$(printf '%02s' "{{ number }}" | tr ' ' 0)"; cd "$day" && \
    if [ -f run.sh ]; then \
        ./run.sh "{{ language }}" {{ args }}; \
    else \
        ../shared/run.sh "{{ language }}" {{ args }}; \
    fi

deps:
    npm ci --prefer-offline --no-audit --no-fund

test:
    @for day in day[0-9][0-9]; do \
        [ -d "$day" ] || continue; \
        (cd "$day" && if [ -f test.sh ]; then ./test.sh; else ../shared/test.sh; fi) || exit; \
    done

fmt:
    mise run engine:fmt
