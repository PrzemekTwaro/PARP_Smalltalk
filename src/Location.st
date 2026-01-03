
Object subclass: Location [
    | name description floor objects directions lockedMessage people |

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

    people [ ^people ]


    fullDescription [
        | full sStream |
        sStream := WriteStream on: (String new).
        sStream nextPutAll: '--- '; nextPutAll: name; nextPutAll: ' ---'; cr.
        sStream nextPutAll: description; cr.

        (people isEmpty) ifFalse: [
            sStream nextPutAll: 'You see: '.
            people do: [:p | sStream nextPutAll: p; nextPutAll: ' '].
            sStream cr.
        ].

        (objects isEmpty) ifFalse: [
            sStream nextPutAll: 'Items here: '.
            objects keys do: [:o | sStream nextPutAll: o; nextPutAll: ' '].
            sStream cr.
        ].

        sStream nextPutAll: 'Available exits: '.
        directions do: [:d | sStream nextPutAll: '[', d, '] '].
        sStream cr.

        ^sStream contents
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
            ^ 'No map available for this floor.'
    ]
]