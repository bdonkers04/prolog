locate_values(Target, Numbers, Locations) :-
    scan_list(Target, Numbers, 1, Locations).


scan_list(_, [], _, []).


scan_list(Target, [Target|Remaining], Index, [Index|Found]) :-
    NewIndex is Index + 1,
    scan_list(Target, Remaining, NewIndex, Found).


scan_list(Target, [Current|Remaining], Index, Found) :-
    Target \= Current,
    NewIndex is Index + 1,
    scan_list(Target, Remaining, NewIndex, Found).
