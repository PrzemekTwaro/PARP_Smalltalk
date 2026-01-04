!GameState methodsFor: 'world building'!

buildElevators
    | left_elevator right_elevator |

    left_elevator := Location new.
    left_elevator name: 'left elevator'.
    left_elevator descriptionFromLines: #(
        'You are in the left elevator.'
        'From here you can go to:'
        '-1: left wing'
        '0: cisco academy'
        '1: left corridor'
        '28: floor 28 *Am I getting crazy? Probably...*'
    ).
    left_elevator addNeighbor: 'left wing'; addNeighbor: 'cisco academy'; addNeighbor: 'left corridor'; addNeighbor: 'floor 28'.

    right_elevator := Location new.
    right_elevator name: 'right elevator'.
    right_elevator descriptionFromLines: #(
        'You are in the right elevator.'
        'From here you can go to:'
        '-1: right wing'
        '0: coatroom'
        '1: right corridor'
        '28: floor 28 *Am I getting crazy? Probably...*'
    ).
    right_elevator addNeighbor: 'right wing'; addNeighbor: 'coatroom'; addNeighbor: 'right corridor'; addNeighbor: 'floor 28'.


    self registerLocation: left_elevator.
    self registerLocation: right_elevator.
! !