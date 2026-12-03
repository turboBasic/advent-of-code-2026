Rebol []

do %../../shared/rebol/advent-test.r3
do %solution.r3

example: [
    "57" "57" "55" "57" "76" "78" "57" "45" "43" "78" "43"
    "76" "43" "78" "57" "45" "57" "76" "43" "43" "76"
]

check "product-of" 186276 product-of [76 57 43]
check "product-of empty" 1 product-of []
check "most common" 186276 most-common-product example
check "least common" 193050 least-common-product example

finish
