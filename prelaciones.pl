% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Manuel González
%  Carnet: 21-10250
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados
% prelacion_total(A, B): se verifica recursivamente si A es en algún momento requisito de B
% para probar la funcion basta con realizar "?- prelacion_total(X, Y)." con X, Y siendo tanto
% variables como un valor como "ma1111", "ci3725", entre otros. En caso de usar variables, se
% ha de presionar ";" despues de que aparezca el resultado de la consulta individual para pasar
% a la siguiente.
prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :- prela(A, C),
			  prelacion_total(C, B).
	
% cadena(A, B, Camino): Similar a la aplicación de DFS vista en clase, pero sin la verificacion
% que garantiza que no se tome un término 2 veces. para usarlo basta con realizar 
% "?- cadena(X, Y, C)." con X, Y siendo tanto variables como un valor como "ma1111", "ci3725", etc.
% se presiona ; para concluir la ejecución recibiendo "false."
cadena(A, B, Camino):-
	cadena_rec(A,B,[A], Inv), reverse(Inv, Camino).
	
cadena_rec(A, A, Vis, Vis).
cadena_rec(A, B, Vis, Camino ) :- 
	prela(A, C),
	cadena_rec(C, B , [C | Vis], Camino).


% no_miembro(X, Lista): Se verifica recursivamente si el término llega a 2 casos bases, o se consigue,
% por consigueinte en false (es miembro), o no se consigue (no es miembro).
% se prueba con "?- no_miembro(X, C)." donde X es un termino, Lista  es una lista de la forma [Xl,Yl,..]
% donde Xl,Yl, ..., son términos.
no_miembro(X, [X |_ ]):-
       false.
no_miembro(_, []).
no_miembro(X, [A | Cola]) :-
        X \== A,
	no_miembro(X, Cola).


% cadena_segura(A, B, Camino): Mismo patrón que DFS, solo que en ligar de \+ se comprueba si 
% no es miembro manualmente, ahora no falla con bucles. 
% se prueba igual que cadena, dìgase "?- cadena(X, Y, C)." 
cadena_segura(A, B, Camino):-
	cadena_seg_rec(A,B,[A], Inv), reverse(Inv, Camino).
	
cadena_seg_rec(A, A, Vis, Vis).
cadena_seg_rec(A, B, Vis, Camino ) :- 
	prela(A, C),
	no_miembro(C, Vis),
	cadena_seg_rec(C, B , [C | Vis], Camino).

