FileStream fileIn: 'Items.st'.
FileStream fileIn: 'Location.st'.
FileStream fileIn: 'GameState.st'.
FileStream fileIn: 'FirstFloor.st'.
FileStream fileIn: 'Basement.st'.
FileStream fileIn: 'GroundFloor.st'.
FileStream fileIn: 'Floor28.st'.
FileStream fileIn: 'Elevators.st'.
FileStream fileIn: 'Interface.st'.
FileStream fileIn: 'Dialog.st'.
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

    introText := #(
    'Reminder: Screenplay isn''t based on any real situations.'
    'Please don''t try copying any part of the game at PW.'
    ''
    '-------------------- Welcome to PARP Adventure Game -------------------'
    '-----------------------------------------------------------------------'
    'At the end of the lecture you wake up in the lecture hall 133 on EiTI campus.'
    'Phone: beep...beep.'
    'You look at your phone.'
    'It''s an email from the dean himself, saying:'
    ''
    '"Dear Student,'
    'due to your recent misconduct and lack of academic effort,'
    'we are forced to EXPEL YOU from the university..."'
    ''
    '*What the hell? I may have blown up the toilet with a firecracker one time...'
    ' but is it that much of a deal?* --> you think to yourself.'
    ''
    'YOU NEED TO TALK TO THE DEAN!!!'
    ).

    instructionsText := #(
    ' '
    'Instructions: '
    'go place -> go to the place'
    'take object -> to take an object to your inventory'
    'look -> to look around you'
    'talk person -> to talk to a person'
    'show respect -> to see how many respect points you have'
    'show money -> to see how much money you have'
    'show map -> to see the map of the current floor'
    'inventory -> to see your current inventory'
    'check object -> investigate the object'
    'instructions -> available instructions'
    'quit -> to quit the game'
    ).

    printLines: anArray [
        anArray do: [ :string | Transcript show: string; cr ]
    ]

   showIntro [
       self printLines: introText.
    ]

    showInstructions [
      self printLines: instructionsText
    ]

    readCommand [
        Transcript show: '> '.
        ^FileStream stdin nextLine
    ]

    run [
        | cmd |

        self showIntro.

        self showInstructions.


        engine look: state.

        [ isGameOver ] whileFalse: [

            Interface prompt.
            cmd := FileStream stdin nextLine.
            Transcript cr.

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