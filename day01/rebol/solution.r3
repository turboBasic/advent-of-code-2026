Rebol []

do %../../shared/rebol/advent-day.r3

product-of: function [ids [block!]] [
    result: 1
    foreach id ids [result: result * id]
    result
]

ids-by-count: function [
    "Returns IDs ordered from least to most common"
    lines [block!] "One ID per string"
][
    counts: make map! []
    foreach line lines [
        id: to integer! line
        counts/:id: 1 + any [counts/:id 0]
    ]
    extract sort/skip/compare to block! counts 2 2 2
]

most-common-product: function [lines [block!]] [
    product-of skip tail ids-by-count lines -3
]

least-common-product: function [lines [block!]] [
    product-of copy/part ids-by-count lines 3
]

main: does [
    day: advent-day system/options/script system/script/args
    print ["answer 1:" most-common-product day/input-lines]
    print ["answer 2:" least-common-product day/input-lines]
]

; run only as the main script, so solution_test.r3 can `do` this file
if %solution.r3 = second split-path system/options/script [main]
