% Question 2: your SPARQL queries rewritten in Datalog. Run with: clingo kg_triples.lp queries.lp
%
% kg_triples.lp (written by step 8 of the notebook) contains your mapped data as facts:
% one unary predicate per class and one binary predicate per property, named after the
% class or property with a lowercase first letter, e.g.
%   student(9000).
%   hasFirstName(9000, "Lauren").
% Step 8 lists all the predicates and shows an example of each.
%
% Define one predicate per question: query1, query2, ... Its instances are the answers.
% You may define helper predicates in this file. If a query cannot be written in plain
% Datalog, leave it out and explain why in your report.

% Query 1: What was the highest grade received in any offering of "mie444" at the University of Toronto?
% query1(Grade) :- ...

mie444Grade(G) :- university(U), universityName(U,"University of Toronto"), course(C), courseCode(C,"mie444"), offeredBy(C,U), offeringOf(O,C), hasOffering(T,O), grade(T,G).

higherGrade(G) :- mie444Grade(G), mie444Grade(H), H > G.

query1(G) :- mie444Grade(G), not higherGrade(G).

% Query 2: What are all the course titles for second-year courses? (Course code "XXX2YY")
% query2(Title) :- ...

% N/A

% Query 3: What are the full names (first and last) of professors teaching at least two courses?
% query3(First, Last) :- ...

query3(First,Last) :- professor(P), hasFirstName(P,First), hasLastName(P,Last), taughtBy(O1,P), offeringOf(O1,C1), taughtBy(O2,P), offeringOf(O2,C2), C1 != C2.

% Query 4: What are the full names (first and last) of all students who have taken at least one course taught by "Patrick Flores"?
% query4(First, Last) :- ...

query4(First,Last) :- professor(P), hasFirstName(P,"Patrick"), hasLastName(P,"Flores"), taughtBy(O,P), hasOffering(T,O), hasStudent(T,S), student(S), hasFirstName(S,First), hasLastName(S,Last).

% Query 5: Which students (full names) have never taken a course taught by "Kelsey Lewis"?
% query5(First, Last) :- ...

takenByKelsey(S) :- professor(P), hasFirstName(P,"Kelsey"), hasLastName(P,"Lewis"), taughtBy(O,P), hasOffering(T,O), hasStudent(T,S).

query5(First,Last) :- student(S), hasFirstName(S,First), hasLastName(S,Last), not takenByKelsey(S).

% Query 6: List all students (full names) who have taken the "Control Systems I" course and also failed at least one other course (a failing grade is 49 or below).
% query6(First, Last) :- ...

query6(First,Last) :- student(S), hasFirstName(S,First), hasLastName(S,Last), hasStudent(T1,S), hasOffering(T1,O1), offeringOf(O1,C1), courseName(C1,"Control Systems I"), hasStudent(T2,S), hasOffering(T2,O2), offeringOf(O2,C2), 
                    grade(T2,G),
                    C1 != C2, G <= 49.

% Query 7: What are the full names and emails of all persons?
% query7(First, Last, Email) :- ...

%inference rules I need
person(X) :- student(X).
person(X) :- professor(X).

query7(First,Last,Email) :- person(X), hasFirstName(X,First), hasLastName(X,Last), hasEmail(X,Email).
