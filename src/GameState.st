
Object subclass: GameState[
    |money respect currentLocation allLocations inventory talkMap events libraryPrice |

    GameState class >> new[
        ^super new initialize
    ]

    initialize [
        money := 200.
        respect := 0.
        inventory := OrderedCollection new.
        allLocations := Dictionary new.
        talkMap := Dictionary new.
        events := Set new.
        events add: 'rottenMilkInChest'.
        libraryPrice := 150.
    ]

    buildWorld [
        self buildFirstFloor.
        self buildBasement.
        self buildElevators.
        self buildGroundFloor.
        self buildFloor28.

        currentLocation := allLocations at: 'lecture 133' ifAbsent: [
        Transcript show: 'ERROR: lecture 133 not found in allLocations dictionary.'; cr.
        nil.
        ].
    ]

    money [ ^money ]

    addMoney: anAmount [
        money := money + anAmount.
        Transcript show: 'You have gained ', anAmount printString, ' zl'; cr; cr.
    ]

    spendMoney: anAmount [
        (money < anAmount) ifTrue: [
            Transcript show: 'You don''t have enough money!'; cr.
            ^false
        ].

        money := money - anAmount.
        Transcript show: 'You have spent ', anAmount printString, ' zl'; cr; cr.
        ^true
    ]
    respect [ ^respect ]

    addRespect: points [
        respect := respect + points.
        Transcript show: 'You have '.
        (points > 0)
            ifTrue: [ Transcript show: 'gained ', points printString ]
            ifFalse: [ Transcript show: 'lost ', points abs printString ].
        Transcript show: ' respect points!'; cr; cr.
    ]

    currentLocation [
        ^currentLocation
    ]


    currentLocation: newLocation[
        currentLocation := newLocation
    ]

    allLocations [
        ^allLocations
    ]

    registerLocation: aLocation [
    allLocations at: (aLocation name) put: aLocation.
    ]

    inventory [
        ^inventory
    ]

    inventory: aCollection [
        inventory := aCollection
    ]

    onTalkTo: aName put: aBlock [
        talkMap at: aName put: aBlock.
    ]

    talkBlockFor: aName [
        ^ talkMap at: aName ifAbsent: [ nil ]
    ]

    updateTalk: aName with: aBlock [
        talkMap at: aName put: aBlock.
    ]
    hasEvent: aString [
        ^events includes: aString
    ]

    addEvent: aString [
        events add: aString.
    ]
    removeEvent: aString [
        events remove: aString ifAbsent: [ ^self ].
    ]

    libraryPrice [
        ^libraryPrice
    ]

    updateLibraryPrice: newPrice [
        libraryPrice := newPrice
    ]

]