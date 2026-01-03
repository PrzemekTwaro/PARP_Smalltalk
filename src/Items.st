
Object subclass: Item[
    | name |

    Item class >> newNamed: aName [
        ^ (self new) name: aName
    ]

    name: aString [
        name := aString
    ]

    name [
        ^name
    ]

]