% Реализовать сортировку списка выбором.

% Поиск мин элемента
find_min([H], H) :- !.
find_min([H|T], Min) :-
    find_min(T, SubMin),
    (H < SubMin -> 
		Min = H 
	; 
		Min = SubMin
	).

% Найденный минимум убирается из списка
remove_element(X, [X|T], T) :- !.
remove_element(X, [H|T], [H|Result]) :-
    remove_element(X, T, Result).

% Сортировка выбором
selection_sort([], []) :- !.
selection_sort(Unsorted, [Min|Sorted]) :-
    find_min(Unsorted, Min),              
    remove_element(Min, Unsorted, Rest),
    selection_sort(Rest, Sorted).

% Главный предикат
start :-
    write('Enter list with numbers (exp: [1, -2, 23].): '), nl, read(List),
	selection_sort(List, Sorted),
	write('Sorting result: '), nl, write(Sorted).