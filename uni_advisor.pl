% =============================================================
%  UNIVERSITY DEGREE ELIGIBILITY EXPERT SYSTEM (Sri Lanka)
%  -------------------------------------------------------------
%  Advises an A/L student which university degree programmes they
%  are eligible for, based on their A/L stream, Z-score & district.
%
%  Features:
%    - Number-based input (no need to type long words)
%    - Shows ELIGIBLE degrees + NOT-YET-ELIGIBLE in your field
%    - why(N) / why_not(N) explanation for any degree
%    - Interactive numbered menu for navigation
%
%  Built for SWI-Prolog.  Load:  consult('uni_advisor.pl').
%  Then type:   advise.     (also  go.  or  start.)
%
%  NOTE: Z-score cutoffs are ILLUSTRATIVE sample values.
% =============================================================


% -------------------------------------------------------------
%  DYNAMIC PREDICATES  (hold the current student's answers)
% -------------------------------------------------------------
:- dynamic student_stream/1.
:- dynamic student_zscore/1.
:- dynamic student_district/1.
:- dynamic student_interest/1.


% =============================================================
%  SECTION 1 : KNOWLEDGE BASE  (FACTS)
% =============================================================

% --- Numbered options for input menus ------------------------
stream_no(1, physical_science).
stream_no(2, bio_science).
stream_no(3, commerce).
stream_no(4, arts).
stream_no(5, technology).

district_no(1, colombo).
district_no(2, gampaha).
district_no(3, kalutara).

interest_no(1, medicine).
interest_no(2, engineering).
interest_no(3, it).
interest_no(4, management).
interest_no(5, law).
interest_no(6, science).
interest_no(7, arts).
interest_no(8, any).

% --- Degree numbers ------------------------------------------
degree_id(1,  mbbs).
degree_id(2,  bds).
degree_id(3,  bvsc).
degree_id(4,  bpharm).
degree_id(5,  nursing).
degree_id(6,  eng).
degree_id(7,  aie).
degree_id(8,  arch).
degree_id(9,  phys).
degree_id(10, cs).
degree_id(11, it).
degree_id(12, bba).
degree_id(13, acc).
degree_id(14, econ).
degree_id(15, llb).
degree_id(16, ba).

% --- Degree facts: degree(Code, Name, University, AllowedStreams, Career)
degree(mbbs,   'Medicine (MBBS)',                 'University of Colombo',      [bio_science],                   medicine).
degree(bds,    'Dental Surgery (BDS)',            'University of Peradeniya',   [bio_science],                   medicine).
degree(bvsc,   'Veterinary Science (BVSc)',       'University of Peradeniya',   [bio_science],                   medicine).
degree(bpharm, 'Pharmacy (B.Pharm)',              'University of Sri J\'pura',  [bio_science],                   medicine).
degree(nursing,'Nursing (BSc)',                   'University of Colombo',      [bio_science],                   medicine).

degree(eng,    'Engineering (BSc Eng)',           'University of Moratuwa',     [physical_science],              engineering).
% Artificial Intelligence is now an IT-field degree (not engineering)
degree(aie,    'Artificial Intelligence',         'University of Moratuwa',     [physical_science],              it).
degree(arch,   'Architecture (B.Arch)',           'University of Moratuwa',     [physical_science],              engineering).
degree(phys,   'Physical Science (BSc)',          'University of Colombo',      [physical_science],              science).
degree(cs,     'Computer Science (BSc)',          'University of Colombo',      [physical_science],              it).
degree(it,     'Information Technology (BSc IT)', 'University of Moratuwa',     [physical_science, bio_science], it).

degree(bba,    'Business Admin (BBA)',            'University of Sri J\'pura',  [commerce],                      management).
degree(acc,    'Accountancy (B.Sc)',              'University of Sri J\'pura',  [commerce],                      management).
degree(econ,   'Economics (BA)',                  'University of Colombo',      [commerce],                      management).

degree(llb,    'Law (LLB)',                        'University of Colombo',     [arts],                          law).
degree(ba,     'Arts (BA General)',               'University of Kelaniya',     [arts],                          arts).


% --- Z-score cutoffs:  cutoff(Code, District, MinZScore) -----
% Medicine
cutoff(mbbs, colombo,  1.92).   cutoff(mbbs, gampaha, 1.88).   cutoff(mbbs, kalutara, 1.84).
cutoff(bds,  colombo,  1.80).   cutoff(bds,  gampaha, 1.76).   cutoff(bds,  kalutara, 1.72).
cutoff(bvsc, colombo,  1.55).   cutoff(bvsc, gampaha, 1.50).   cutoff(bvsc, kalutara, 1.46).
cutoff(bpharm,colombo, 1.60).   cutoff(bpharm,gampaha, 1.55).  cutoff(bpharm,kalutara, 1.50).
cutoff(nursing,colombo,1.20).   cutoff(nursing,gampaha,1.15).  cutoff(nursing,kalutara,1.10).
% Engineering / Physical Science
cutoff(eng,  colombo,  1.85).   cutoff(eng,  gampaha, 1.80).   cutoff(eng,  kalutara, 1.75).
cutoff(arch, colombo,  1.50).   cutoff(arch, gampaha, 1.45).   cutoff(arch, kalutara, 1.40).
cutoff(phys, colombo,  1.05).   cutoff(phys, gampaha, 1.00).   cutoff(phys, kalutara, 0.95).
cutoff(cs,   colombo,  1.70).   cutoff(cs,   gampaha, 1.65).   cutoff(cs,   kalutara, 1.60).
% Artificial Intelligence (Moratuwa): Physical Science only, Z >= 2.0
cutoff(aie,  colombo,  2.00).   cutoff(aie,  gampaha, 2.00).   cutoff(aie,  kalutara, 2.00).
% Information Technology (Moratuwa): Physical OR Bio, Z >= 1.5
cutoff(it,   colombo,  1.50).   cutoff(it,   gampaha, 1.50).   cutoff(it,   kalutara, 1.50).
% Commerce
cutoff(bba,  colombo,  1.45).   cutoff(bba,  gampaha, 1.40).   cutoff(bba,  kalutara, 1.35).
cutoff(acc,  colombo,  1.55).   cutoff(acc,  gampaha, 1.50).   cutoff(acc,  kalutara, 1.45).
cutoff(econ, colombo,  1.10).   cutoff(econ, gampaha, 1.05).   cutoff(econ, kalutara, 1.00).
% Arts
cutoff(llb,  colombo,  1.60).   cutoff(llb,  gampaha, 1.55).   cutoff(llb,  kalutara, 1.50).
cutoff(ba,   colombo,  0.80).   cutoff(ba,   gampaha, 0.75).   cutoff(ba,   kalutara, 0.70).


% =============================================================
%  SECTION 2 : INFERENCE RULES
% =============================================================

% eligible(Code) : both stream and Z-score conditions pass.
eligible(Code) :-
    degree(Code, _, _, AllowedStreams, _),
    student_stream(S),
    member(S, AllowedStreams),
    student_zscore(Z),
    student_district(D),
    cutoff(Code, D, Min),
    Z >= Min.

% matches_interest/1 : filter by career interest.
matches_interest(_) :-
    student_interest(any), !.
matches_interest(Code) :-
    degree(Code, _, _, _, Career),
    student_interest(Career).

% field_not_eligible(Code) : stream & interest match, but not eligible.
field_not_eligible(Code) :-
    degree(Code, _, _, AllowedStreams, _),
    student_stream(S),
    member(S, AllowedStreams),
    matches_interest(Code),
    \+ eligible(Code).

% resolve/2 : turn a NUMBER or a CODE into a valid degree code.
resolve(X, Code) :- degree_id(X, Code).
resolve(X, X)    :- degree(X, _, _, _, _).


% =============================================================
%  SECTION 3 : HELPERS THAT SHOW NUMBERS WITH VALUES
% =============================================================

% Print a single value as "#N name"
print_stream(S)   :- stream_no(N, S),   write('#'), write(N), write(' '), write(S).
print_district(D) :- district_no(N, D), write('#'), write(N), write(' '), write(D).
print_interest(I) :- interest_no(N, I), write('#'), write(N), write(' '), write(I).

% Print a list of streams (e.g. [physical_science, bio_science]) with numbers
print_streams([]).
print_streams([S])       :- !, print_stream(S).
print_streams([S|Rest])  :- print_stream(S), write(', '), print_streams(Rest).


% =============================================================
%  SECTION 4 : LIST ALL DEGREES  (fail-driven loop)
% =============================================================

list_degrees :-
    nl, write('--- ALL DEGREES (number . code  name) ---'), nl,
    degree_id(N, Code),
    degree(Code, Name, _, _, _),
    write('  '), write(N), write('.  ['), write(Code), write(']  '), write(Name), nl,
    fail.
list_degrees :- nl.


% =============================================================
%  SECTION 5 : INTERACTIVE CONSULTATION  (number-based input)
% =============================================================

go    :- advise.
start :- advise.

advise :-
    clear_session,
    nl,
    write('==========================================='), nl,
    write('  SRI LANKAN UNIVERSITY ADMISSION ADVISOR  '), nl,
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

% -------- Numbered input prompts -----------------------------
ask_stream :-
    nl, write('Your A/L stream?  (enter number)'), nl,
    write('  1. physical_science'), nl,
    write('  2. bio_science'), nl,
    write('  3. commerce'), nl,
    write('  4. arts'), nl,
    write('  5. technology'), nl,
    write('> '),
    read(N),
    ( stream_no(N, S)
    -> assertz(student_stream(S))
    ;  write('  !! Invalid choice. Enter 1, 2, 3, 4 or 5.'), nl, ask_stream
    ).

ask_zscore :-
    nl, write('Your Z-score?  (e.g. 1.85)'), nl,
    write('> '),
    read(Z),
    ( number(Z)
    -> assertz(student_zscore(Z))
    ;  write('  !! Please enter a number.'), nl, ask_zscore
    ).

ask_district :-
    nl, write('Your district?  (enter number)'), nl,
    write('  1. colombo'), nl,
    write('  2. gampaha'), nl,
    write('  3. kalutara'), nl,
    write('> '),
    read(N),
    ( district_no(N, D)
    -> assertz(student_district(D))
    ;  write('  !! Invalid choice. Enter 1, 2 or 3.'), nl, ask_district
    ).

ask_interest :-
    nl, write('Career interest?  (enter number)'), nl,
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
%  SECTION 6 : RESULTS DISPLAY
% =============================================================

% Recap of the four answers (with their numbers)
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

% Print a list of degrees with number, code, name, cutoff vs student Z
print_list([]).
print_list([Code|Rest]) :-
    degree_id(N, Code),
    degree(Code, Name, Uni, _, _),
    student_zscore(Z),
    student_district(D),
    cutoff(Code, D, Min),
    write('  '), write(N), write('. ['), write(Code), write(']  '), write(Name), nl,
    write('     '), write(Uni), write('  (cutoff '), write(Min),
    write(', you have '), write(Z), write(')'), nl,
    print_list(Rest).

% Helper: write the number of the first degree in a list (for hint examples)
print_first([Code|_]) :-
    degree_id(N, Code), write(N).


% =============================================================
%  SECTION 7 : NAVIGATION MENU
% =============================================================

menu :-
    nl,
    write('========================================='), nl,
    write('              WHAT NEXT?                  '), nl,
    write('========================================='), nl,
    write('  1. Check WHY you are eligible'), nl,
    write('     (explains why a degree was recommended)'), nl,
    write('  2. Check WHY NOT you are not eligible'), nl,
    write('     (shows which condition failed)'), nl,
    write('  3. View all 16 degrees'), nl,
    write('  4. Start a new consultation'), nl,
    write('  5. Exit'), nl, nl,
    write('Enter your choice (1-5): '),
    read(Choice),
    handle(Choice).

handle(1) :-
    nl, write('Enter degree number (e.g. 7): '),
    read(N), why(N), menu.

handle(2) :-
    nl, write('Enter degree number (e.g. 1): '),
    read(N), why_not(N), menu.

handle(3) :-
    list_degrees, menu.

handle(4) :-
    advise.

handle(5) :-
    nl,
    write('==========================================='), nl,
    write('  Thank you for using the Expert System!   '), nl,
    write('  Type  advise.  to start again anytime.   '), nl,
    write('==========================================='), nl.

handle(_) :-
    write('  !! Invalid choice. Please enter 1, 2, 3, 4 or 5.'), nl,
    menu.


% =============================================================
%  SECTION 8 : EXPLANATION FACILITY  ("why" / "why_not")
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
    degree(Code, Name, Uni, AllowedStreams, Career),
    student_stream(S),
    student_zscore(Z),
    student_district(D),
    nl,
    write('========================================='), nl,
    write('  EXPLANATION FOR #'), write(N), write('  ['), write(Code), write(']'), nl,
    write('  '), write(Name), nl,
    write('========================================='), nl,
    % Rule 1: stream  -- show numbers next to streams
    ( member(S, AllowedStreams)
    -> write('  [OK] Stream: you are in '), print_stream(S),
       write(', which this degree accepts.'), nl
    ;  write('  [X ] Stream: this accepts '), print_streams(AllowedStreams),
       write(' but you are in '), print_stream(S), write('.'), nl
    ),
    % Rule 2: z-score vs cutoff  -- show district number
    ( cutoff(Code, D, Min)
    -> ( Z >= Min
       -> write('  [OK] Z-score: '), write(Z), write(' >= cutoff '), write(Min),
          write(' for '), print_district(D), write(' district.'), nl
       ;  write('  [X ] Z-score: '), write(Z), write(' < cutoff '), write(Min),
          write(' for '), print_district(D), write(' district.'), nl
       )
    ;  write('  [? ] No cutoff data for '), write(Code),
       write(' in '), print_district(D), write(' district.'), nl
    ),
    % Rule 3: career interest  -- show interest number
    ( student_interest(any)
    -> write('  [OK] Interest: matches your career goal (#8 any).'), nl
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
%  SECTION 9 : STARTUP MESSAGE
% =============================================================

greet :-
    nl,
    write('University Admission Expert System loaded.'), nl,
    write('Type   advise.   (or  go.  or  start.)  to begin.'), nl, nl.

:- greet.
