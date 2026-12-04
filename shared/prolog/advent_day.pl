:- module(advent_day, [advent_day_input_lines/2]).

:- use_module(library(readutil)).

%!  advent_day_input_lines(+Argv, -Lines)
%
%   Read the input file named by the first command-line argument, or
%   inputs.txt when no argument is provided, and return its non-empty lines.
advent_day_input_lines(Argv, Lines) :-
    ( Argv = [Input|_] -> true ; Input = 'inputs.txt' ),
    read_file_to_string(Input, Text, []),
    split_string(Text, "\n", "\r", Parts),
    exclude(==(""), Parts, Lines).
