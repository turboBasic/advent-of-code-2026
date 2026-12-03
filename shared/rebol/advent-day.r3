Rebol [
    Title: "Advent day wrapper"
    Purpose: "Resolve day directory, number and input lines for a solution"
]

; Usage from dayNN/rebol/solution.r3, run through day01/run.sh (cwd is the day dir):
;     do %../../shared/rebol/advent-day.r3
;     day: advent-day system/options/script system/script/args

advent-day: function [
    "Returns an object with day-dir, number, input-file and input-lines"
    solution [file!] "Path of the solution script"
    args [block! none!] "Script arguments; the first overrides the input file name"
][
    day-dir: first split-path dirize clean-path first split-path clean-path solution
    digit: charset "0123456789"
    name: to string! second split-path day-dir
    unless parse name ["day" copy digits some digit "/"] [
        cause-error 'user 'message reduce [rejoin ["Not a day directory: " name]]
    ]

    input-file: either all [args not empty? args] [to file! first args] [%inputs.txt]
    input-file: clean-path either #"/" = first input-file [input-file] [day-dir/:input-file]

    make object! compose/only [
        day-dir: (day-dir)
        number: (to integer! digits)
        input-file: (input-file)
        input-lines: (read/lines input-file)
    ]
]
