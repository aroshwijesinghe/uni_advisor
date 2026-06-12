% =============================================================
%  UNIVERSITY DEGREE ELIGIBILITY EXPERT SYSTEM (Sri Lanka)
%  -- RULES FILE --
%  This file contains the logic and interactive consultation system.
%  The facts (degrees, districts, cutoffs) are loaded from the facts file.
% =============================================================

:- consult('uni_advisor_facts.pl').

% -------------------------------------------------------------
%  DYNAMIC PREDICATES
% -------------------------------------------------------------
:- dynamic student_stream/1.
:- dynamic student_zscore/1.
:- dynamic student_district/1.
:- dynamic student_interest/1.

% =============================================================
%  SECTION 1 : INFERENCE RULES
% =============================================================

eligible(Code) :-
    degree(Code, _, _, AllowedStreams, _),
    student_stream(S),
    member(S, AllowedStreams),
    student_zscore(Z),
    student_district(D),
    cutoff(Code, D, Min),
    Z >= Min.

matches_interest(_) :- student_interest(any), !.
matches_interest(Code) :-
    degree(Code, _, _, _, Career),
    student_interest(Career).

field_not_eligible(Code) :-
    degree(Code, _, _, AllowedStreams, _),
    student_stream(S),
    member(S, AllowedStreams),
    matches_interest(Code),
    \+ eligible(Code).

resolve(X, Code) :- degree_id(X, Code).
resolve(X, X)    :- degree(X, _, _, _, _).

% =============================================================
%  SECTION 2 : DISPLAY HELPERS
% =============================================================

print_stream(S)   :- stream_no(N, S),   write('#'), write(N), write(' '), write(S).
print_district(D) :- district_no(N, D), write('#'), write(N), write(' '), write(D).
print_interest(I) :- interest_no(N, I), write('#'), write(N), write(' '), write(I).

print_streams([]).
print_streams([S])       :- !, print_stream(S).
print_streams([S|Rest])  :- print_stream(S), write(', '), print_streams(Rest).

print_uni(UCode) :- university(UCode, Full), write(Full).

% =============================================================
%  SECTION 3 : LIST ALL DEGREES / UNIVERSITIES / DISTRICTS
% =============================================================

list_degrees :-
    nl, write('--- ALL DEGREES (#num [code] name @ university) ---'), nl,
    degree_id(N, Code),
    degree(Code, Name, UCode, _, _),
    university(UCode, Uni),
    write('  '), write(N), write('. ['), write(Code), write(']  '),
    write(Name), write('  @ '), write(Uni), nl,
    fail.
list_degrees :- nl.

list_universities :-
    nl, write('--- 10 MAIN GOVERNMENT UNIVERSITIES ---'), nl,
    university(_, Full),
    write('  * '), write(Full), nl,
    fail.
list_universities :- nl.

list_districts :-
    nl, write('--- ALL 25 DISTRICTS ---'), nl,
    district_no(N, D),
    write('  '), write(N), write('. '), write(D), nl,
    fail.
list_districts :- nl.

% =============================================================
%  SECTION 4 : INTERACTIVE CONSULTATION
% =============================================================

go    :- advise.
start :- advise.

advise :-
    clear_session,
    nl,
    write('==========================================='), nl,
    write('  SRI LANKAN UNIVERSITY ADMISSION ADVISOR  '), nl,
    write('     Extended: 10 unis, 25 districts       '), nl,
    write('==========================================='), nl, nl,
    ask_stream,
    ask_zscore,
    ask_district,
    ask_interest,
    nl,
    show_recap,
    show_results,
    menu.

clear_session :-
    ( retract(student_stream(_))   ; true ),
    ( retract(student_zscore(_))   ; true ),
    ( retract(student_district(_)) ; true ),
    ( retract(student_interest(_)) ; true ).

ask_stream :-
    nl, write('Your A/L stream? (enter number)'), nl,
    write('  1. physical_science'), nl,
    write('  2. bio_science'), nl,
    write('  3. commerce'), nl,
    write('  4. arts'), nl,
    write('> '),
    read(N),
    ( stream_no(N, S)
    -> assertz(student_stream(S))
    ;  write('  !! Invalid choice. Enter 1, 2, 3 or 4.'), nl, ask_stream
    ).

ask_zscore :-
    nl, write('Your Z-score? (e.g. 1.85)'), nl,
    write('> '),
    read(Z),
    ( number(Z)
    -> assertz(student_zscore(Z))
    ;  write('  !! Please enter a number.'), nl, ask_zscore
    ).

ask_district :-
    nl, write('Your district? (enter number 1-25)'), nl,
    show_district_menu,
    write('> '),
    read(N),
    ( district_no(N, D)
    -> assertz(student_district(D))
    ;  write('  !! Invalid choice. Enter 1 to 25.'), nl, ask_district
    ).

show_district_menu :-
    district_no(N, D),
    ( N < 10 -> write('   ') ; write('  ') ),
    write(N), write('. '), write(D),
    ( 0 is N mod 2 -> nl ; write('       ') ),
    fail.
show_district_menu :- nl.

ask_interest :-
    nl, write('Career interest? (enter number)'), nl,
    write('  1. medicine'), nl,
    write('  2. engineering'), nl,
    write('  3. it'), nl,
    write('  4. management'), nl,
    write('  5. law'), nl,
    write('  6. science'), nl,
    write('  7. arts'), nl,
    write('  8. any   (show me everything)'), nl,
    write('> '),
    read(N),
    ( interest_no(N, I)
    -> assertz(student_interest(I))
    ;  write('  !! Invalid choice. Enter 1 to 8.'), nl, ask_interest
    ).

% =============================================================
%  SECTION 5 : RESULTS DISPLAY
% =============================================================

show_recap :-
    student_stream(S), student_zscore(Z),
    student_district(D), student_interest(I),
    write('---------- YOUR ANSWERS ----------'), nl,
    write('  Stream  : '), print_stream(S),   nl,
    write('  Z-score : '), write(Z),          nl,
    write('  District: '), print_district(D), nl,
    write('  Interest: '), print_interest(I), nl, nl.

show_results :-
    show_eligible,
    show_not_eligible.

show_eligible :-
    write('========================================='), nl,
    write('   DEGREES YOU ARE ELIGIBLE FOR           '), nl,
    write('========================================='), nl, nl,
    ( bagof(Code, ( eligible(Code), matches_interest(Code) ), Eligible)
    -> print_list(Eligible), nl,
       write('  >> Type  why(N).  to see WHY you qualify.'), nl,
       write('     Example:  why('), print_first(Eligible), write(').'), nl
    ;  write('  (none found for your stream, Z-score and interest)'), nl,
       suggest_closest
    ).

show_not_eligible :-
    nl,
    write('========================================='), nl,
    write('   IN YOUR FIELD - NOT YET ELIGIBLE       '), nl,
    write('========================================='), nl, nl,
    ( bagof(Code, field_not_eligible(Code), NotElig)
    -> print_list(NotElig), nl,
       write('  >> Type  why_not(N).  to see WHAT IS MISSING.'), nl,
       write('     Example:  why_not('), print_first(NotElig), write(').'), nl
    ;  write('  (none -- you qualify for everything in your field!)'), nl
    ).

suggest_closest :-
    ( bagof(Code, eligible(Code), AnyElig)
    -> nl, write('  However, ignoring your stated interest, you ARE eligible for:'), nl, nl,
       print_list(AnyElig)
    ;  nl, write('  Even ignoring interest, your Z-score does not clear'), nl,
       write('  any cutoff in your stream and district.'), nl
    ).

print_list([]).
print_list([Code|Rest]) :-
    degree_id(N, Code),
    degree(Code, Name, UCode, _, _),
    university(UCode, Uni),
    student_zscore(Z),
    student_district(D),
    cutoff(Code, D, Min),
    write('  '), write(N), write('. ['), write(Code), write(']  '), write(Name), nl,
    write('     '), write(Uni), write('  (cutoff '), write(Min),
    write(', you have '), write(Z), write(')'), nl,
    print_list(Rest).

print_first([Code|_]) :-
    degree_id(N, Code), write(N).

% =============================================================
%  SECTION 6 : NAVIGATION MENU
% =============================================================

menu :-
    nl,
    write('========================================='), nl,
    write('              WHAT NEXT?                  '), nl,
    write('========================================='), nl,
    write('  1. Check WHY you are eligible'), nl,
    write('  2. Check WHY NOT you are not eligible'), nl,
    write('  3. View all degrees'), nl,
    write('  4. View all 10 universities'), nl,
    write('  5. View all 25 districts'), nl,
    write('  6. Start a new consultation'), nl,
    write('  7. Exit'), nl, nl,
    write('Enter your choice (1-7): '),
    read(Choice),
    handle(Choice).

handle(1) :- nl, write('Enter degree number: '), read(N), why(N), menu.
handle(2) :- nl, write('Enter degree number: '), read(N), why_not(N), menu.
handle(3) :- list_degrees, menu.
handle(4) :- list_universities, menu.
handle(5) :- list_districts, menu.
handle(6) :- advise.
handle(7) :-
    nl, write('==========================================='), nl,
    write('  Thank you for using the Expert System!   '), nl,
    write('  Type  advise.  to start again anytime.   '), nl,
    write('==========================================='), nl.
handle(_) :- write('  !! Invalid choice. Please enter 1-7.'), nl, menu.

% =============================================================
%  SECTION 7 : EXPLANATION FACILITY
% =============================================================

why(X) :-
    ( resolve(X, Code)
    -> explain(Code)
    ;  write('No degree found for "'), write(X),
       write('". Type 3 in the menu to see all degrees.'), nl
    ).

why_not(X) :- why(X).

explain(Code) :-
    degree_id(N, Code),
    degree(Code, Name, UCode, AllowedStreams, Career),
    university(UCode, Uni),
    student_stream(S),
    student_zscore(Z),
    student_district(D),
    nl,
    write('========================================='), nl,
    write('  EXPLANATION FOR #'), write(N), write('  ['), write(Code), write(']'), nl,
    write('  '), write(Name), nl,
    write('  '), write(Uni), nl,
    write('========================================='), nl,
    ( member(S, AllowedStreams)
    -> write('  [OK] Stream: you are in '), print_stream(S),
       write(', which this degree accepts.'), nl
    ;  write('  [X ] Stream: this accepts '), print_streams(AllowedStreams),
       write(' but you are in '), print_stream(S), write('.'), nl
    ),
    ( cutoff(Code, D, Min)
    -> ( Z >= Min
       -> write('  [OK] Z-score: '), write(Z), write(' >= cutoff '), write(Min),
          write(' for '), print_district(D), write(' district.'), nl
       ;  write('  [X ] Z-score: '), write(Z), write(' < cutoff '), write(Min),
          write(' for '), print_district(D), write(' district.'), nl,
          Diff is Min - Z,
          write('       (you are short by '), write(Diff), write(').'), nl
       )
    ;  write('  [? ] No cutoff data for '), write(Code),
       write(' in '), print_district(D), write(' district.'), nl
    ),
    ( student_interest(any)
    -> write('  [OK] Interest: matches your goal (#8 any).'), nl
    ;  ( student_interest(Career)
       -> write('  [OK] Interest: degree field is '), print_interest(Career),
          write(', matches your goal.'), nl
       ;  write('  [i ] Interest: degree field is '), print_interest(Career),
          write(' (not your stated goal).'), nl
       )
    ),
    nl,
    write('-----------------------------------------'), nl,
    ( eligible(Code)
    -> write('  VERDICT: ELIGIBLE for '), write(Uni), write('.'), nl
    ;  write('  VERDICT: NOT eligible (one or more conditions failed).'), nl
    ),
    write('-----------------------------------------'), nl.

% =============================================================
%  SECTION 8 : STARTUP MESSAGE
% =============================================================

greet :-
    nl,
    write('University Admission Expert System (Extended) loaded.'), nl,
    write('  10 main government universities'), nl,
    write('  All 25 districts of Sri Lanka'), nl,
    write('  57 degree programmes'), nl, nl,
    write('Type   advise.   (or  go.  or  start.)  to begin.'), nl, nl.

:- greet.
