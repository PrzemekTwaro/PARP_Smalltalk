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
        (tokens size < 2) ifTrue: [ ^Interface message: 'Take what?' ].

        itemName := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].

        (gs currentLocation objects includesKey: itemName) ifTrue: [
            gs currentLocation removeObject: itemName.
            gs inventory add: (Item newNamed: itemName).
            Interface message: ('You took: ', itemName).
        ] ifFalse: [
            Interface message: ('There is no ', itemName, ' here.').
        ].
    ]

    talk: tokens withState: gs [
        | personName |
        (tokens size < 2) ifTrue: [ ^Transcript show: 'Talk to whom?'; cr ].

        personName := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].

        (gs currentLocation people includes: personName) ifTrue: [
            self startConversationWith: personName state: gs.

        ] ifFalse: [
            Interface message: (personName, ' is not here.').
        ].
    ]

    startConversationWith: aName state: gs [

        (aName = 'student 133') ifTrue: [
            Interface message: 'Student: You know what, I think I''m done with this class.'.
            Interface message: 'Student: It is sooo boring, most people can''t take it anymore.'.
            Interface message: 'You: Yeah, I totally agree with you.'.
            Interface message: 'You: Bro I got this weird message from our faculty, look.'.
            Interface message: 'Student: Oh damn, It doesn''t look good. Better go talk to the Dean bro...'.

        ^self


        ].
    ]


    look: gs [
        | loc |
        loc := gs currentLocation.

        Interface description: loc description.

        (loc objects isEmpty) ifFalse: [
            Transcript show: 'Items here: '.
            loc objects keys do: [:o | Transcript show: o; show: ', '].
            Transcript cr.
        ].
        Transcript cr.

    ]

    showMoney: gs [
        Interface stat: gs money label: 'Money'.
    ]

    showRespect: gs [
        Interface stat: gs respect label: 'Respect'.
    ]

   showInventory: gs [
    | names |
    names := gs inventory collect: [:item | item name].
    Transcript show: 'Inventory: ', names asArray printString; cr.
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