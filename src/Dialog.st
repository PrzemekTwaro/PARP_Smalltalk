Object subclass: Dialog [
    

    Dialog class >> printDialog: aString [
        Transcript show: aString; cr.
        stdin next. "Czeka na naciśnięcie Enter"
    ]

    Dialog class >> getChoice [
        | line choice |
        [
            line := stdin nextLine.
            line isNil ifTrue: [ ^0 ]. "Obsługa końca pliku"
            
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
