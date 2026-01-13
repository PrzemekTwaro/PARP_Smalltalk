Object subclass: Dialog [
    

    Dialog class >> printDialog: aString [
        Transcript show: aString; cr.
        stdin next. 
    ]

    Dialog class >> getChoice [
        | line choice |
        [
            line := stdin nextLine.
            line isNil ifTrue: [ ^0 ]. 
            
            choice := line asInteger.
            choice notNil
        ] whileFalse: [
            Transcript show: 'Please enter a valid number.'; cr.
        ].
        ^choice
    ]

    Dialog class >> getChoiceFrom: low to: high [
        | n |
        [
            n := self getChoice.
            (n >= low and: [ n <= high ])
        ] whileFalse: [
            Transcript show: ('Please enter a number between ', low printString, ' and ', high printString); cr.
        ].
        ^n
    ]
]
