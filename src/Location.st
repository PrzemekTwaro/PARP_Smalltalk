
Object subclass: Location [
    | name description floor objects directions lockedMessage people canEnter |

    Location class >> new [
        ^super new initialize
    ]

    initialize [
        name := ''.
        description := ''.
        floor := 'None'.
        objects := Dictionary new.
        directions := OrderedCollection new.
        lockedMessage := ''.
        people := OrderedCollection new.
        canEnter := [:gs | true].
    ]


    name: aString [ name := aString ]
    name [ ^name ]

    description: aString [ description := aString ]
    description [ ^description ]

    floor: aFloorName [ floor := aFloorName ]
    floor [ ^floor ]

    lockedMessage: aString [ lockedMessage := aString ]
    lockedMessage [ ^lockedMessage ]


    addNeighbor: aLocationName [
        directions add: aLocationName.
    ]

    directions [ ^directions ]


    addObject: anObject [
        objects at: (anObject name) put: anObject.
    ]

    removeObject: anObjectName [
        ^objects removeKey: anObjectName ifAbsent: [ nil ]
    ]

    objects [ ^objects ]


    addPerson: aName [
        people add: aName.
    ]
    removePerson: aName [
        people remove: aName ifAbsent: [ ^self ].
    ]

    people [ ^people ]


    fullDescription [
        | sStream |
        sStream := WriteStream on: (String new: 500).
        sStream nextPutAll: '--- '; nextPutAll: name; nextPutAll: ' ---'; cr.

        "Output each line of description separately"
        description linesDo: [:line |
            sStream nextPutAll: line; cr
        ].
        sStream cr.

        (objects isEmpty) ifFalse: [
            sStream nextPutAll: 'Items here: '.
            objects keys do: [:o | sStream nextPutAll: o; nextPutAll: ' '].
            sStream cr.
        ].

        ^sStream contents
    ]

    canEnter: aValue [
        canEnter := aValue.
    ]

    descriptionFromLines: aCollection [
        | sStream |
        sStream := WriteStream on: (String new: 500).
        aCollection do: [:line |
            sStream nextPutAll: line; nl
        ].
        description := sStream contents.
    ]

    canEnterWith: aGameState [
        ^canEnter value: aGameState
    ]

    getMapForCurrentFloor [
        (floor = 'GroundFloor') ifTrue: [
            ^ '
        [left elevator]     [caffe] [amplitron club]     [nice mens toilet] [library]       [right elevator]
        [cisco academy]--------------------------------[ugly corridor]----------------------------[coatroom]'
            ].
            (floor = 'FirstFloor') ifTrue: [
                ^ '
                        [left elevator]     [lecture 161]    [mens toilet]    [lecture 133]    [right elevator]
        [womens toilet]--[left corridor]-----[corridor D]-----[corridor E]----[corridor F]-----[right corridor]
                                                            [deans office]'
            ].
        (floor = 'Basement') ifTrue: [
            ^ '
            [left_elevator]                  [wrs]                                         [right_elevator]
            [left wing]-----[corridor A]-----[corridor B]----[corridor C]---[chill zone]---[right wing]"
                                             [lab 09]        [restroom]'
        ].
            ^ 'No map available for this floor.'
    ]
]