% ============================================================
% Assignment 8: Building a Family Tree in Prolog
% Description: Family Tree Knowledge Base using logical rules
%              and recursion.
% ============================================================

% ---------------------------
% Basic Facts
% ---------------------------

% parent(Parent, Child)
parent(oliver, sophia).
parent(oliver, james).
parent(emma, sophia).
parent(emma, james).

parent(james, lily).
parent(james, ethan).
parent(isabella, lily).
parent(isabella, ethan).

parent(sophia, mia).
parent(sophia, lucas).
parent(noah, mia).
parent(noah, lucas).

% Gender facts
male(oliver).
male(james).
male(noah).
male(ethan).
male(lucas).

female(emma).
female(sophia).
female(isabella).
female(lily).
female(mia).

% ---------------------------
% Derived Relationships
% ---------------------------

% Father: X is father of Y if X is male and parent of Y
father(X, Y) :-
    male(X),
    parent(X, Y).

% Mother: X is mother of Y if X is female and parent of Y
mother(X, Y) :-
    female(X),
    parent(X, Y).

% Sibling: X and Y share a parent and are not the same person
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Grandparent: X is grandparent of Y if X is parent of Z and Z is parent of Y
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Cousin: X and Y are cousins if their parents are siblings
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% ---------------------------
% Recursive Relationships
% ---------------------------

% Ancestor (recursive)
% Base case: parent
ancestor(X, Y) :-
    parent(X, Y).

% Recursive case
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% Descendant (recursive)
% Base case
descendant(X, Y) :-
    parent(Y, X).

% Recursive case
descendant(X, Y) :-
    parent(Z, X),
    descendant(Z, Y).