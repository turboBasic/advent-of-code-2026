Rebol [
    Title: "Advent test helpers"
    Purpose: "Minimal assertions for dayNN/rebol/solution_test.r3"
]

; Usage from dayNN/rebol/solution_test.r3, run by dayNN/test.sh:
;     do %../../shared/rebol/advent-test.r3
;     check "name" expected actual
;     finish

failures: 0

check: func [
    "Compares expected and actual, printing one result line"
    name [string!]
    expected
    actual
][
    either expected = actual [
        print ["ok  " name]
    ][
        print ["FAIL" name "expected" mold expected "got" mold actual]
        failures: failures + 1
    ]
]

finish: does [
    "Exits with status 1 if any check failed"
    if failures > 0 [quit/return 1]
]
