% Question 1 rules. The facts are in kb_facts.lp; the comments in that file explain them.

% ---------------------------------------------------------------
% Required predicates
% ---------------------------------------------------------------

% passed(S, C): student S has completed course C with a grade of 50 or above.
passed(S,C) :- completed(S,C,G), G >= 50.

% failed(S, C): student S has completed course C with a grade below 50.
failed(S,C) :- completed(S,C,G), G < 50.

% requires(C, P): P is a prerequisite of C, directly or indirectly
% (a prerequisite of a prerequisite, and so on).
requires(C,P) :- prerequisite(C,P).
requires(C,P) :- prerequisite(C,X), requires(X,P).

% missingPrereq(S, C): student S cannot take course C because they have not passed
% (or have not taken) one of its prerequisites.
missingPrereq(S,C) :- student(S,_,_), requires(C,P), not passed(S,P).

% canTake(S, C): student S can take course C, because they have not passed it
% previously, and they have passed every prerequisite of C.
canTake(S,C) :- student(S,_,_), course(C,_,_,_), not passed(S,C), not missingPrereq(S,C).

% ---------------------------------------------------------------
% Integrity constraints (at least one; the data must satisfy it)
% A constraint  :- body.  rejects every answer set in which the body is true.
% ---------------------------------------------------------------
:- requires(C,C).

% ---------------------------------------------------------------
% Helper predicates (optional)
% ---------------------------------------------------------------
