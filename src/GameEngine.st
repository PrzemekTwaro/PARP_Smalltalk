Object subclass: GameEngine [

    process: input withState: gs [
        | tokens command |
        tokens := input tokenize: ' '.
        (tokens size = 0) ifTrue: [ ^self ].
        command := tokens first.


        command = 'go' ifTrue: [ ^self go: tokens withState: gs ].
        command = 'take' ifTrue: [ ^self take: tokens withState: gs ].
        command = 'look' ifTrue: [ ^self look: gs ].
        command = 'talk' ifTrue: [ ^self talk: tokens withState: gs ].
        command = 'inventory' ifTrue: [ ^self showInventory: gs ].
        command = 'instructions' ifTrue: [ ^self showInstructions ].


        (input = 'show respect') ifTrue: [ ^self showRespect: gs ].
        (input = 'show money') ifTrue: [ ^self showMoney: gs ].
        (input = 'show map') ifTrue: [ ^self showMap: gs ].

        Transcript show: 'Unknown command.'; cr.
    ]



    go: tokens withState: gs [
        | target |
        (tokens size < 2) ifTrue: [ ^Transcript show: 'Go where?'; cr ].
        target := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].


        (gs currentLocation directions includes: target) ifTrue: [
            gs currentLocation: (gs allLocations at: target).
            self look: gs.
        ] ifFalse: [
            Transcript show: 'You can''t go there.'; cr.
        ].
    ]

    take: tokens withState: gs [
        | itemName |
        (tokens size < 2) ifTrue: [ ^Transcript show: 'Take what?'; cr ].


        itemName := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].


        (gs currentLocation objects includesKey: itemName) ifTrue: [
            gs currentLocation removeObject: itemName.
            gs inventory add: itemName.
            Transcript show: 'You took: ', itemName; cr.
        ] ifFalse: [
            Transcript show: 'There is no ', itemName, ' here.'; cr.
    ].
    ]

    talk: tokens withState: gs [
        | personName |
        (tokens size < 2) ifTrue: [ ^Transcript show: 'Talk to whom?'; cr ].

        personName := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].

        (gs currentLocation people includes: personName) ifTrue: [
            Transcript show: 'You are talking to ', personName, '...'; cr.

        ] ifFalse: [
            Transcript show: personName, ' is not here.'; cr.
        ].
    ]


    look: gs [
        Transcript show: gs currentLocation fullDescription; cr.
    ]

    showMoney: gs [
        Transcript show: 'Balance: ', gs money printString, ' zl'; cr.
    ]

    showRespect: gs [
        Transcript show: 'Respect: ', gs respect printString; cr.
    ]

    showInventory: gs [
        Transcript show: 'Inventory: ', gs inventory asArray printString; cr.
    ]

    showMap: gs [
        | textMap |
        textMap := gs currentLocation getMapForCurrentFloor.
        Transcript cr; show: textMap; cr;cr.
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
]