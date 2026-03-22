% Трое ребят вышли гулять с собакой, кошкой и хомячком. 
% Известно, что Петя не любит кошек и живет в одном подъезде с хозяйкой хомячка. Лена дружит с Таней, гуляющей с кошкой. 
% Определить, с каким животным гулял каждый из детей?

% Решение
solve(Result) :-
    Result = [ (petya, Animal1), (lena, Animal2), (tanya, Animal3) ],
    Animals = [dog, cat, hamster],
    
    member((_, dog), Result),
    member((_, cat), Result),
    member((_, hamster), Result),
    
    % Таня гуляет с кошкой
    member((tanya, cat), Result),
    
    % Петя не любит кошек 
    not(member((petya, cat), Result)),
    
    % Петя живет в одном подъезде с хозяйкой хомячка 
    not(member((petya, hamster), Result)),
    
    !.

% Главный предикат
start :-
    solve(Solution),
    write('Result: '), nl,
    print_solution(Solution).

print_solution([]).
print_solution([(Child, Animal)|T]) :-
    format('~w walk with ~w~n', [Child, Animal]),
    print_solution(T).