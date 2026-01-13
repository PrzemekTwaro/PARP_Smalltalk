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
        command = 'check' ifTrue: [ ^self check: tokens withState: gs ].
        command = 'open' ifTrue: [ ^self open: tokens withState: gs ].

        (input = 'show respect') ifTrue: [ ^self showRespect: gs ].
        (input = 'show money') ifTrue: [ ^self showMoney: gs ].
        (input = 'show map') ifTrue: [ ^self showMap: gs ].
        (input = 'create waffles') ifTrue: [ ^self createWaffles: gs ].
        (input = 'kick rat') ifTrue: [ ^self kickRat: gs ].

        Transcript show: 'Unknown command.'; cr.
    ]



    go: tokens withState: gs [
        | target nextLoc |
        (tokens size < 2) ifTrue: [ ^Interface message: 'Go where?' ].
        target := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].

        (gs currentLocation directions includes: target) ifTrue: [
            nextLoc := gs allLocations at: target ifAbsent: [ nil ].

            nextLoc ifNotNil: [

                (nextLoc canEnterWith: gs) ifTrue: [
                    gs currentLocation: nextLoc.
                    self look: gs.
                ] ifFalse: [

                    Interface message: nextLoc lockedMessage.
                ].
        ].
        ] ifFalse: [
            Interface message: 'You can''t go there.'.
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
            itemName = 'piece of paper' ifTrue: [
                self check: tokens withState: gs.
            ].
        ] ifFalse: [
            Interface message: ('There is no ', itemName, ' here.').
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
            show: 'check object . -> investigate the object' ;cr;
            show: 'instructions -> available instructions' ;cr;
            show: 'quit -> to quit the game' ;cr.
    ]

    talk: tokens withState: gs [
    | personName talkBlock |
    (tokens size < 2) ifTrue: [ ^Transcript show: 'Talk to whom?'; cr ].
    personName := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].

    (gs currentLocation people includes: personName) ifTrue: [
        talkBlock := gs talkBlockFor: personName.
        talkBlock notNil
            ifTrue: [ talkBlock value: gs ]
            ifFalse: [ Interface message: personName, ' has nothing to say.' ].
    ] ifFalse: [
        Interface message: (personName, ' is not here.').
    ].
    ]

    check: tokens withState: gs [
        | itemName item |
        (tokens size < 2) ifTrue: [ ^Transcript show: 'Check what?'; cr ].

        itemName := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].

        itemName = 'piece of paper' ifTrue: [
            item := gs inventory
                detect: [:obj | obj name = 'piece of paper']
                ifNone: [ nil ].

            item notNil ifTrue: [
                Dialog printDialog: 'You look closely at the note...'.
                Dialog printDialog: '''code is 1234ABC'' is written on paper'.
            ] ifFalse: [
                Transcript show: 'You don''t have that piece of paper to investigate.'; cr.
            ].
            ^self
        ].

        Transcript show: 'You don''t find anything unusual about that.'; cr.
        ^self
    ]
    open: tokens withState: gs [
        | itemName choice |
        (tokens size < 2) ifTrue: [ ^Transcript show: 'Open what?'; cr ].
        itemName := (tokens copyFrom: 2) fold: [:a :b | a, ' ', b].

        (itemName = 'chest') ifTrue: [
            (gs currentLocation name = 'left wing') ifTrue: [
                (gs hasEvent: 'rottenMilkInChest') ifTrue: [
                    Transcript show: 'There is a bottle of milk inside.';cr.
                    Transcript show: 'It looks like it had been there since last year. It''s not safe to take it.';cr.

                    (gs hasEvent: 'waffle_task') ifTrue: [
                        Dialog printDialog: '*We need that milk so we can make waffles...*'.
                    ].

                    Transcript show: '1. take it'; cr.
                    Transcript show: '2. leave it'; cr.

                    choice := Dialog getChoiceFrom: 1 to: 2.

                    choice = 1 ifTrue: [
                        Transcript show: 'You took it.';cr.
                        gs inventory add: (Item newNamed: 'rotten milk').
                        gs removeEvent: 'rottenMilkInChest'.
                    ] ifFalse: [
                        Transcript show: 'Better not.';cr.
                    ].
                ] ifFalse: [
                    Transcript show: 'It looks like there is nothing here.';cr.
                ].
            ] ifFalse: [
                Transcript show: 'There is no chest here.'; cr.
            ].
            ^self
        ].

        Transcript show: 'You can''t open that.'; cr.
        ^self
    ]
    createWaffles: gs [
        | hasFlour hasSugar hasMilk isAtWrs wrsLoc |

        hasFlour := gs inventory anySatisfy: [:item | item name = 'bag of flour'].
        hasSugar := gs inventory anySatisfy: [:item | item name = 'sugar'].
        hasMilk  := gs inventory anySatisfy: [:item | item name = 'rotten milk'].
        isAtWrs  := gs currentLocation name = 'wrs'.

        (isAtWrs and: [hasFlour and: [hasSugar and: [hasMilk]]]) ifTrue: [
            Dialog printDialog: 'wrs girl: NICE!!!'.
            Dialog printDialog: 'wrs girl: Now you can spread the information about our waffles.'.
            Dialog printDialog: 'wrs girl: Also take some for yourself.'.

            gs inventory: (gs inventory reject: [:item |
                #('bag of flour' 'sugar' 'rotten milk') includes: item name]).

            gs inventory add: (Item newNamed: 'waffles').
            gs removeEvent: 'waffleQuest'.
            gs addEvent: 'waffleQuestCompleted'.
            gs addRespect: 100.

            wrsLoc := gs allLocations at: 'wrs'.
            wrsLoc description: 'You enter wrs. It smells like fresh waffles. The wrs girl is here'.

            gs updateTalk: 'wrs girl' with: (gs talkBlockFor: 'wrs girl finished').

        ] ifFalse: [
            Transcript show: 'You can''t do that here or you don''t have all ingredients!'; cr; cr.
        ].
        ^self
    ]

    kickRat: gs [
        ((gs currentLocation name = 'restroom') and: [gs currentLocation people includes: 'rat']) ifTrue: [
            Dialog printDialog: 'You kick the rat! It squeaks loudly and runs away through a hole in the wall.'.
            gs addEvent: 'ratKicked'.
            gs currentLocation removePerson: 'rat'.
            gs currentLocation description: 'You enter the restroom. It''s empty and quiet.'.
        ] ifFalse: [
            Transcript show: 'There is no rat here to kick!'; cr.
        ].
        ^self
    ]
]