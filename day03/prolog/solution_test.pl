:- use_module(library(plunit)).
:- use_module('../../shared/prolog/advent_day').
:- use_module(solution).

% example(Expected, Rows): Expected counts axis-aligned squares only.
example(1, ["#...#", ".....", ".....", ".....", "#...#"]).
example(1, [".#..#", ".....", ".....", ".#..#", "....."]).
example(1, [".....", ".....", ".##..", ".##..", "....."]).
example(1, ["#.###", ".##.#", "##.##", ".#.#.", ".##.#"]).
example(2, ["#..#", ".##.", ".##.", "#..#"]).
example(2, ["#...#", ".....", "..#.#", ".....", "#.#.#"]).
example(2, ["#...#..", ".......", "..#...#", ".......", "#...#..", ".......", "..#...#"]).
example(2, [".##..", ".##.#", ".....", "#.##.", "..##."]).
example(5, ["#.#.#", ".....", "#.#.#", ".....", "#.#.#"]).
example(30, ["#####", "#####", "#####", "#####", "#####"]).

% rotated(Expected, Rows): Expected counts squares at any rotation.
rotated(1, ["#...#", ".....", ".....", ".....", "#...#"]).
rotated(1, [".#...", "....#", ".....", "#....", "...#."]).
rotated(1, ["..#..", ".....", "#...#", ".....", "..#.."]).
rotated(1, ["....#..", ".......", "#......", ".......", "......#", ".......", "..#...."]).
rotated(6, ["#..#..#", ".......", ".......", "#..#..#", ".......", ".......", "#..#..#"]).
rotated(6, ["..#....", "....#..", ".#....#", "...#...", "#....#.", "..#....", "....#.."]).
rotated(5, ["#.###", ".##.#", "##.##", ".#.#.", ".##.#"]).
rotated(196, ["#######", "#######", "#######", "#######", "#######", "#######", "#######"]).

:- begin_tests(squares).

test(axis_aligned, [forall(example(Expected, Rows)), true(Axis == Expected)]) :-
    count_squares(Rows, Axis, _).

test(any_rotation, [forall(rotated(Expected, Rows)), true(Any == Expected)]) :-
    count_squares(Rows, _, Any).

test(tilted_only, true(Counts == 0-1)) :-
    count_squares([".#...", "....#", ".....", "#....", "...#."], Axis, Any),
    Counts = Axis-Any.

test(empty_grid, true(Counts == 0-0)) :-
    count_squares([], Axis, Any),
    Counts = Axis-Any.

test(no_trees, true(Counts == 0-0)) :-
    count_squares(["...", "..."], Axis, Any),
    Counts = Axis-Any.

test(read_input_lines) :-
    tmp_file_stream(text, Input, Stream),
    write(Stream, "first\r\n\nsecond\n"),
    close(Stream),
    setup_call_cleanup(
        true,
        advent_day_input_lines([Input], Lines),
        delete_file(Input)
    ),
    Lines == ["first", "second"].

:- end_tests(squares).
