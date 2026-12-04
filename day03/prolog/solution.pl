:- module(solution, [count_squares/3]).

:- use_module(library(main)).
:- use_module('../../shared/prolog/advent_day').

:- initialization(main, main).

main(Argv) :-
    advent_day_input_lines(Argv, Rows),
    count_squares(Rows, Axis, Any),
    format("answer 1: ~d~n", [Axis]),
    format("answer 2: ~d~n", [Any]).

% Counts squares whose four corners are all trees.
%
% A square is found once, from its one edge P->Q with dx > 0 and dy >= 0:
% of the four rotations of a square's edge vectors, exactly one lies in that
% quadrant. The other two corners follow by rotating the edge by 90 degrees.
% Axis-aligned squares are the ones with dy = 0.

:- dynamic tree/2.

%!  count_squares(+Rows, -Axis, -Any)
%
%   Rows is a list of strings, one per grid row; # is a tree.
count_squares(Rows, Axis, Any) :-
    retractall(tree(_, _)),
    forall(( nth1(X, Rows, Row),
             string_chars(Row, Chars),
             nth1(Y, Chars, '#')
           ),
           assertz(tree(X, Y))),
    aggregate_all(count, square(0), Axis),
    aggregate_all(count, square(_), Any).

square(Dy) :-
    tree(X1, Y1),
    tree(X2, Y2),
    X2 > X1,
    Y2 >= Y1,
    Dx is X2 - X1,
    Dy is Y2 - Y1,
    X3 is X1 + Dy,
    Y3 is Y1 - Dx,
    tree(X3, Y3),
    X4 is X2 + Dy,
    Y4 is Y2 - Dx,
    tree(X4, Y4).
