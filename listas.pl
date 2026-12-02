% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Manuel González
%  Carnet: 21-10250
% =====================================================================
:- encoding(utf8).

% Se inicializa el caso Base, luego se verifica recursivamente si cada termino es igual, 
% de ser así se suma 1 al contador, caso contrario se añade el término a comprimida.
% Para ejecutar se usa  "?- comprimir(Lista, X)." donde Lista es una lista de términos
% X es una variable o una lista que debería ser la lista comprimida.
comprimir(+Lista, Comprimida):-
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




