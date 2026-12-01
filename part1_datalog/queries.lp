% Question 1 queries. Run with: clingo kb_facts.lp kb_rules.lp queries.lp
%
% Define one predicate per question: query1, query2, ... Its instances are the answers.
% You can use the predicates of kb_facts.lp, your rules in kb_rules.lp, and helper
% predicates that you define in this file.

% Query 1: What are the codes and titles of all courses that mie451 requires, directly or indirectly?
% query1(Code, Title) :- ...
query1(Code, Title) :- requires(mie451, Code), course(Code, Title, _, _).


% Query 2: Which students (full names) can take mie368?
% query2(First, Last) :- ...
query2(F,L) :- student(S,F,L), canTake(S,mie368).


% Query 3: Which students (full names) have failed at least one course?
% query3(First, Last) :- ...
query3(F,L) :- student(S,F,L), failed(S,_).


% Query 4: Which instructors (full names) teach only first-year courses?
% query4(First, Last) :- ...
teachesNonFirstYear(I) :- teaches(I,C), course(C,_,_,Y), Y != 1.

query4(F,L) :- instructor(I,F,L,_), teaches(I,C), course(C,_,_,1), not teachesNonFirstYear(I).


% Query 5: Which students (full names) are enrolled in a course without having passed all of its prerequisites, and in which course?
% query5(First, Last, Course) :- ...
query5(F,L,C) :- student(S,F,L), enrolled(S,C), missingPrereq(S,C).

