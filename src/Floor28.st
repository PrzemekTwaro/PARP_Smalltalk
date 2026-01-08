!GameState methodsFor: 'world building'!

buildFloor28
    | floor_28 |


" FLOOR 28 "

    floor_28 := Location new.
    floor_28 name: 'floor 28'.
    floor_28 descriptionFromLines: #(
        '*Am I at the 28th floor?*'
        '*No... it must be a halucination*'
        '*I should get back to the elevator*'
        'It seems like both left and right elevators became one.'
        'You can use whichever you want.'
    ).
    floor_28 addNeighbor: 'right elevator'; addNeighbor: 'left elevator'.

    self registerLocation: floor_28.
! !