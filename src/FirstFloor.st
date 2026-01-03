
!GameState methodsFor: 'world building'!

buildFirstFloor
    | lecture133 |

    lecture133 := Location new.
    lecture133 name: 'lecture 133'.
    lecture133 description: 'You are in the lecture hall 133.'.
    lecture133 floor: 'FirstFloor'.

    self registerLocation: lecture133.
!