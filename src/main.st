FileStream fileIn: 'Location.st'.
FileStream fileIn: 'GameState.st'.
FileStream fileIn: 'FirstFloor.st'.


FileStream fileIn: 'GameEngine.st'.

Object subclass: Game [
    | isGameOver state engine |

    Game class >> new [
        ^super new init
    ]

    init [
        isGameOver := false.

        state := GameState new.
        state buildWorld.
        engine := GameEngine new.
    ]

   showIntro [
        Transcript
            show: 'Reminder: Screenplay isn''t based on any real situations.'; cr;
            show: 'Please don''t try copying any part of the game at PW.'; cr;
            cr;
            show: '-------------------- Welcome to PARP Adventure Game -------------------'; cr;
            show: '-----------------------------------------------------------------------'; cr;
            show: 'At the end of the lecture you wake up in the lecture hall 133 on EiTI campus.'; cr;
            show: 'Phone: beep...beep.'; cr;
            show: 'You look at your phone.'; cr;
            show: 'It''s an email from the dean himself, saying:'; cr;
            cr;
            show: '"Dear Student,'; cr;
            show: 'due to your recent misconduct and lack of academic effort,'; cr;
            show: 'we are forced to EXPEL YOU from the university..."'; cr;
            cr;
            show: '*What the hell? I may have blown up the toilet with a firecracker one time...'; cr;
            show: ' but is it that much of a deal?* --> you think to yourself.'; cr;
            cr;
            show: 'YOU NEED TO TALK TO THE DEAN!!!'; cr.


        FileStream stdin nextLine.
    ]

    showInstructions [
        Transcript
            show:'Instructions: '; cr;
            show: 'go place -> go to the place';cr;
            show: 'take object -> to take an object to your inventory';cr;
            show: 'look -> to look around you'; cr;
            show: 'talk person -> to talk to a person';cr;
            show: 'show respect -> to see how many respect points you have';cr;
            show: 'show money -> to see how much money you have';cr;
            show: 'show map -> to see the map of the current floor';cr;
            show: 'inventory -> to see your current inventory' ;cr;
            show: 'instructions -> available instructions' ;cr.
    ]

    readCommand [
        Transcript show: '> '.
        ^FileStream stdin nextLine
    ]

    run [
        | cmd |

        self showIntro.

        Transcript show: (state currentLocation description); cr.

        [ isGameOver ] whileFalse: [
            cmd := self readCommand.

            (cmd = 'quit') ifTrue: [
                isGameOver := true
            ] ifFalse: [

                engine process: cmd withState: state.
            ].
        ].

        Transcript show: 'The end of the game!'; cr.
    ]
]


Game new run.