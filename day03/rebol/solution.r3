Rebol []

do %../../shared/rebol/advent-day.r3

count-squares: function [
    "Counts axis-aligned squares whose four corners are all trees"
    grid [block!] "One string per row; # is a tree"
][
    if empty? grid [return 0]
    rows: length? grid
    cols: length? first grid
    tree?: func [r c] [#"#" = pick pick grid r c]

    total: 0
    repeat r rows [
        repeat c cols [
            if tree? r c [
                ; each square is counted once, from its top-left corner
                repeat k min (rows - r) (cols - c) [
                    if all [
                        tree? r (c + k)
                        tree? (r + k) c
                        tree? (r + k) (c + k)
                    ][total: total + 1]
                ]
            ]
        ]
    ]
    total
]

count-tilted-squares: function [
    "Counts squares with no side parallel to the grid whose four corners are all trees"
    grid [block!] "One string per row; # is a tree"
][
    if empty? grid [return 0]
    rows: length? grid
    cols: length? first grid
    tree?: func [r c] [#"#" = pick pick grid r c]

    total: 0
    repeat r rows [
        repeat c cols [
            if tree? r c [
                ; each square is counted once, from its topmost corner:
                ; right edge (a, b) down/right, left edge (b, -a) down/left.
                ; a, b >= 1 keeps every other corner below the top row.
                repeat a (c - 1) [
                    repeat b (cols - c) [
                        if all [
                            (r + a + b) <= rows
                            tree? (r + a) (c + b)
                            tree? (r + b) (c - a)
                            tree? (r + a + b) (c + b - a)
                        ][total: total + 1]
                    ]
                ]
            ]
        ]
    ]
    total
]

count-all-squares: function [grid [block!]] [
    (count-squares grid) + (count-tilted-squares grid)
]

main: does [
    day: advent-day system/options/script system/script/args
    print ["answer 1:" count-squares day/input-lines]
    print ["answer 2:" count-all-squares day/input-lines]
]

; run only as the main script, so solution_test.r3 can `do` this file
if %solution.r3 = second split-path system/options/script [main]
