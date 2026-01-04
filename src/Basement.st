!GameState methodsFor: 'world building'!

buildBasement
    | right_wing chill_zone corridor_C restroom corridor_B wrs lab_09 corridor_A left_wing |

" RIGHT WING "

    right_wing := Location new.
    right_wing name: 'right wing'.
    right_wing descriptionFromLines: #(
        'You are in right wing.'
        '*ahhh enering this dungeon, I recall the memories from the first semester*'
    ).
    right_wing floor: 'Basement'.
    right_wing addNeighbor: 'right elevator'; addNeighbor: 'chill zone'.

" CHILL ZONE"

    chill_zone := Location new.
    chill_zone name: 'chill zone'.
    chill_zone descriptionFromLines: #(
        'You are entering a room with plenty of people.'
        'You recognize cool guy.'
    ).
    chill_zone floor: 'Basement'.
    chill_zone addNeighbor: 'right wing'; addNeighbor: 'corridor C'.
    chill_zone addPerson: 'cool guy'.

    self onTalkTo: 'cool guy' put: [:gs |
        Dialog printDialog: 'You: Hey, how are you doing?'.
    ].

" CORRIDOR C"

    corridor_C := Location new.
    corridor_C name: 'corridor C'.
    corridor_C descriptionFromLines: #(
        'You are in the corridor C.'
        'There is a bald guy standing in front of restroom.'
    ).
    corridor_C floor: 'Basement'.
    corridor_C addNeighbor: 'chill zone'; addNeighbor: 'restroom'; addNeighbor: 'corridor B'.

    restroom := Location new.
    restroom name: 'restroom'.
    restroom descriptionFromLines: #(
        'You enter the restroom.'
        'There is a rat in the corner'
        'type: kick rat'
    ).
    restroom floor: 'Basement'.
    restroom addNeighbor: 'corridor C'.

    corridor_B := Location new.
    corridor_B name: 'corridor B'.
    corridor_B descriptionFromLines: #(
        'You are in the corridor B.'
    ).
    corridor_B floor: 'Basement'.
    corridor_B addNeighbor: 'corridor C'; addNeighbor: 'corridor A'; addNeighbor: 'wrs'; addNeighbor: 'lab 09'.

    wrs := Location new.
    wrs name: 'wrs'.
    wrs descriptionFromLines: #(
        'You enter wrs.'
        'A wrs girl is going in your direction'
        'type: talk wrs girl'
    ).
    wrs floor: 'Basement'.
    wrs addNeighbor: 'corridor B'.

    lab_09 := Location new.
    lab_09 name: 'lab 09'.
    lab_09 descriptionFromLines: #(
        'Entering this room you constantly hear the sound of buttons on a keybord'
        'Everyone is writing code in total focus'
        'There is one person who looks diffrent.'
        'ah... new guy. Poor man, seems that he doesnt know what to do.'
        'What was his name...? Tobias???'
    ).
    lab_09 floor: 'Basement'.
    lab_09 addNeighbor: 'corridor B'.

    corridor_A := Location new.
    corridor_A name: 'corridor A'.
    corridor_A descriptionFromLines: #(
        'Oh, that smell is killing you.'
        'You are next to a group of programmers.'
        'I guess you can try talking to them, maybe they know something.'
    ).
    corridor_A floor: 'Basement'.
    corridor_A addNeighbor: 'corridor B'; addNeighbor: 'left wing'.

    left_wing := Location new.
    left_wing name: 'left wing'.
    left_wing descriptionFromLines: #(
        'You are in left wing of the basement'
        'The stufy air everywhere...'
        'Thought of resignment coumes through your mind. Is it really worth it?'
        'Maybe somewhere else exists a better place for me.'
        'You can go to the left_elevator if you want to change the floor.'
        'There is a wooden chest in the corner.'
        'Hint:'
        'Type: open chest'
    ).
    left_wing floor: 'Basement'.
    left_wing addNeighbor: 'corridor A'; addNeighbor: 'left elevator'.

    self registerLocation: right_wing.
    self registerLocation: chill_zone.
    self registerLocation: corridor_C.
    self registerLocation: restroom.
    self registerLocation: corridor_B.
    self registerLocation: wrs.
    self registerLocation: lab_09.
    self registerLocation: corridor_A.
    self registerLocation: left_wing.
! !