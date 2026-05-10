:- use_module(library(clpfd)).

solve :-
    %-------------------------------------------------
    % Office positions: 1..5
    %-------------------------------------------------

    Offices = [1,2,3,4,5],

    %-------------------------------------------------
    % Universities
    %-------------------------------------------------

    Universities = [Cambridge, Oxford, MIT, Stanford, Harvard],
    Universities ins 1..5,
    all_different(Universities),

    %-------------------------------------------------
    % Departments
    %-------------------------------------------------

    Departments = [ComputerScience, Mathematics,
                   Philosophy, History, Dept5],
    Departments ins 1..5,
    all_different(Departments),

    %-------------------------------------------------
    % Cars
    %-------------------------------------------------

    Cars = [Tesla, BMW, Mercedes, Volvo, Audi],
    Cars ins 1..5,
    all_different(Cars),

    %-------------------------------------------------
    % Research Areas
    %-------------------------------------------------

    Researches = [ArtificialIntelligence,
                  ClimateChange,
                  QuantumPhysics,
                  Neuroscience,
                  MedievalLiterature],
    Researches ins 1..5,
    all_different(Researches),

    %-------------------------------------------------
    % Office Decor
    %-------------------------------------------------

    Decors = [Blue, Green, Red, Yellow, White],
    Decors ins 1..5,
    all_different(Decors),

    %-------------------------------------------------
    % Drinks
    %-------------------------------------------------

    Drinks = [Espresso, HerbalTea,
              GreenTea, BlackCoffee, Drink5],
    Drinks ins 1..5,
    all_different(Drinks),

    %=================================================
    % Constraints
    %=================================================

    % 1. Computer Science professor has blue decor
    ComputerScience #= Blue,

    % 2. Oxford graduate drives Tesla
    Oxford #= Tesla,

    % 3. AI researcher drinks espresso
    ArtificialIntelligence #= Espresso,

    % 4. Office #1 graduated from Cambridge
    Cambridge #= 1,

    % 5. BMW office adjacent to green office
    abs(BMW - Green) #= 1,

    % 6. Climate Change researcher drinks herbal tea
    ClimateChange #= HerbalTea,

    % 7. Mathematics professor has red decor
    Mathematics #= Red,

    % 8. Mercedes driver researches Quantum Physics
    Mercedes #= QuantumPhysics,

    % 9. Middle office drinks green tea
    GreenTea #= 3,

    % 10. Cambridge office adjacent to yellow office
    abs(Cambridge - Yellow) #= 1,

    % 11. Volvo driver teaches Philosophy
    Volvo #= Philosophy,

    % 12. Neuroscience office adjacent to Audi office
    abs(Neuroscience - Audi) #= 1,

    % 13. History professor drinks black coffee
    History #= BlackCoffee,

    % 14. White office graduated from MIT
    White #= MIT,

    % 15. Stanford office is to the right of Harvard
    Stanford #> Harvard,

    %-------------------------------------------------
    % Labeling
    %-------------------------------------------------

    append([Universities,
            Departments,
            Cars,
            Researches,
            Decors,
            Drinks], Vars),

    labeling([ff], Vars),

    %-------------------------------------------------
    % Output
    %-------------------------------------------------

    writeln('--- Universities ---'),
    writeln([cambridge=Cambridge,
             oxford=Oxford,
             mit=MIT,
             stanford=Stanford,
             harvard=Harvard]),

    writeln('--- Departments ---'),
    writeln([computer_science=ComputerScience,
             mathematics=Mathematics,
             philosophy=Philosophy,
             history=History,
             dept5=Dept5]),

    writeln('--- Cars ---'),
    writeln([tesla=Tesla,
             bmw=BMW,
             mercedes=Mercedes,
             volvo=Volvo,
             audi=Audi]),

    writeln('--- Research ---'),
    writeln([ai=ArtificialIntelligence,
             climate_change=ClimateChange,
             quantum_physics=QuantumPhysics,
             neuroscience=Neuroscience,
             medieval_literature=MedievalLiterature]),

    writeln('--- Decor ---'),
    writeln([blue=Blue,
             green=Green,
             red=Red,
             yellow=Yellow,
             white=White]),

    writeln('--- Drinks ---'),
    writeln([espresso=Espresso,
             herbal_tea=HerbalTea,
             green_tea=GreenTea,
             black_coffee=BlackCoffee,
             drink5=Drink5]),

             format('the Medieval Literature is in office ~w.~n', [MedievalLiterature]).