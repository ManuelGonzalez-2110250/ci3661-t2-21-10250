% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Manuel González
%  Carnet: 21-10250
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o mas .
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(Profesor, Estudiante): Si Profesor da una Materia, && Estudiante
% cursa Materia, entonces true.
% Para el uso de la funcion basta con "?- profesor_de(X, Y)." donde X puede
% ser una variable o un profesor, mientras que Y puede ser una variable
% o un profesor.
profesor_de(Profesor, Estudiante):-
	dicta(Profesor, Materia),
	cursa(Estudiante, Materia).

% aprobado(Estudiante, Materia): si un estuduante cursa la materia, se obtiene la nota
% se combrueba si dicha nota es mayor o igual a 50.
% para probar se usa "?- aprobado(X, Y)." donde X es un estudiante o una variable, Y es una
% materia o una vatiable.
aprobado(Estudiante, Materia):-
	cursa(Estudiante, Materia),
	nota(Estudiante, Materia ,Nota),
	Nota >= 50.

% aplazado(Estudiante): para todas las materias que cursa un estudiante si en alguna la nota es
% menor que 50, true
% para probar se usa "?- aplazado(X)." donde X es un estudiante o una variable,
aplazado(Estudiante):-
	cursa(Estudiante, Materia),
	nota(Estudiante, Materia, Nota),
	Nota < 50.

% aprobo_todas(Estudiante, Ms): si existe una nota del estudainte en la materias de la lista, se ve si es mayor a 50
% se ejecuta con "?- aprobo_todas(X, Lista)." donde X es un estudiante o una variable, Lista es una lista
% de materias.
aprobo_todas(_, []).
aprobo_todas(Estudiante, [Materia | Cola]):-
	nota(Estudiante, Materia, Nota),
	Nota >= 50,
	aprobo_todas(Estudiante, Cola).

% puede_inscribir(Estudiante, Materia): si existe la materia con sus requisitos, se comprueban si el estudiante
% aprobó todos. para ejecutar basta con puede_inscribir(X,Y) donde X es un estudiante, Y es una materia. Ambas
% pueden ser variables.
puede_inscribir(Estudiante, Materia):-
	requisitos(Materia, Ms),
	aprobo_todas(Estudiante, Ms).
	
% companeros(E1, E2): si E1 != a E2, se busca si ambos comparten una materia cursada.
% para ejecutar basta con companeros(X,Y) donde X,Y son estudiantes. Ambas
% pueden ser variables.
companeros(E1, E2):-
	E1 \== E2,
	cursa(E1, Materia),
	cursa(E2, Materia).
