% Между какими степенями двойки расположены все положительные элементы списка?

% Поиск минимума и максимума в списке
find_min_max([H|T], Min, Max) :-
    find_min_max(T, H, H, Min, Max).

% Нерекурсивная ветвь
find_min_max([], CurrentMin, CurrentMax, CurrentMin, CurrentMax).

% Рекурсивная ветвь
find_min_max([H|T], CurrentMin, CurrentMax, Min, Max) :-
    NewMin is min(CurrentMin, H),
    NewMax is max(CurrentMax, H),
    find_min_max(T, NewMin, NewMax, Min, Max).

% Поиск степени двойки для меньшего
find_lower_pow(Target, A) :-
    pow_lower(Target, 0, A).

pow_lower(Target, CurrentA, A) :-
    (2 ** (CurrentA + 1) > Target -> 
        A = CurrentA
    ;   
        NextA is CurrentA + 1,
        pow_lower(Target, NextA, A)
    ).

% Поиск степени двойки для большего
find_upper_pow(Target, B) :-
    pow_upper(Target, 0, B).

pow_upper(Target, CurrentB, B) :-
    (2 ** CurrentB >= Target -> 
        B = CurrentB
    ;   
        NextB is CurrentB + 1,
        pow_upper(Target, NextB, B)
    ).

% Главный предикат
start :-
    write('Enter list with positive numbers (exp: [1, 2, 43].): '), nl, read(List),
    find_min_max(List, Min, Max),
    find_lower_pow(Min, A),
    find_upper_pow(Max, B),
    format('Min: ~w, Max: ~w~n', [Min, Max]),
    format('All elements in the list are between 2^~w and 2^~w', [A, B]).