
Object subclass: Interface [


    Interface class >> description: aString [
        Transcript cr.
        aString linesDo: [:line |
            Transcript show: line; cr
        ].
        Transcript cr.

    ]

    Interface class >> prompt [
        Transcript show: '> '.
    ]

    Interface class >> message: aString [
        Transcript show: '>> ', aString; cr.
    ]

    Interface class >> list: aCollection title: aTitle [
        aCollection isEmpty ifFalse: [
            Transcript show: aTitle, ': '.
            aCollection do: [:item | Transcript show: '[', item asString, '] '].
            Transcript cr.
        ].
    ]

    Interface class >> stat: aValue label: aLabel [
        Transcript show:  aLabel, ': ', aValue printString; cr.
        ]
]