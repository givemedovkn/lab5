% Дано натуральное число n. Дописать к нему цифру k в конец и в начало.

% Рекурсивный предикат
count_digits(0, 0) :- !.
count_digits(N, Len) :-
    N > 0,
    NextN is N // 10,
    count_digits(NextN, SubLen),
    Len is SubLen + 1.

% Основной предикат
start :-
    write('Enter number n: '), read(N),
    write('Enter digit k: '), read(K),
    
    count_digits(N, Len),
    NewN is integer(K * (10 ** Len) + N),
    Result is NewN * 10 + K,
    
    nl, format('Result: ~w', [Result]).