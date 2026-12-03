% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Manuel González
%  Carnet: 21-10250
% =====================================================================
:- encoding(utf8).


% comprimir(Lista, Comprimida):
% Se inicializa el caso Base, luego se verifica recursivamente si cada termino es igual, 
% de ser así se suma 1 al contador, caso contrario se añade el término a comprimida.
% Para ejecutar se usa  "?- comprimir(Lista, X)." donde Lista es una lista de términos
% X es una variable o una lista que debería ser la lista comprimida.
comprimir(Lista, Comprimida):-
	comprimir_aux(Lista, Comprimida).
	
comprimir_aux([], []).	
comprimir_aux([A | Listacola], Comprimida):-
	comprimir_rec(Listacola, A , 1, Comprimida).
	
comprimir_rec([A | Listacola], A, Num, Comprimida):-
	Num1 is Num + 1,
	comprimir_rec(Listacola, A, Num1, Comprimida).
	
comprimir_rec([A | Listacola], B, Cont, [B-Cont | Comprimidacola]):-
	A \== B,
	comprimir_rec(Listacola, A , 1, Comprimidacola).
comprimir_rec([], X, Cont, [X-Cont]).


% expandir(Comprimida, Lista): se comprueba 1 a 1 si el número del par
% coincide con el número de elementos del mismo tipo en la lista.
% para ejecutar se usa "?- cexpandir(Lista, X)." donde Lista es una
% lista cuyos elementos son pares de la forma (X-Num) donde X es un elemento
% Num es un número positivo, X puede ser una vatiable o una lista donde 
% tanto la cantidad de elementos, como el orden coinciden con "Lista".
expandir(Comprimida, Lista):-
	expandir_aux(Comprimida, Lista).
	
expandir_aux([], []).	
expandir_aux([A-Num | Comprimidacola], Lista):-
	Num > 0,
	expandir_rec(A , Num, Sublista),
	expandir_aux(Comprimidacola, Resto),
	append(Sublista, Resto, Lista).
	
expandir_rec(_, 0, []).
expandir_rec(A, Num, [A | Cola]):-
	Num > 0,
	Num1 is Num - 1,
	expandir_rec(A, Num1, Cola).
	


