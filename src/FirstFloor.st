
!GameState methodsFor: 'world building'!

buildFirstFloor
    | lecture133 corridorF corridorE corridorD leftCorridor rightCorridor
      womensToilet mensToilet lecture161 deansOffice |

    lecture133 := Location new.
    lecture133 name: 'lecture 133'.
    lecture133 descriptionFromLines: #(
        'You are in lecture 133.'
        'There are still some students in the room.'
        'there is a student right in front of you.'
        'Type ''talk student 133'' to make a conversation.'
        'You can leave or stay here and die from boredom'
        '...is there nothing that catches your attention??'
    ).
    lecture133 floor: 'FirstFloor'.
    lecture133 addNeighbor: 'corridor F'.
    lecture133 addObject: (Item newNamed: 'phone charger').
    lecture133 addObject: (Item newNamed: 'money banknote').
    lecture133 addPerson: 'student 133'.


    corridorF := Location new.
    corridorF name: 'corridor F'.
    corridorF descriptionFromLines: #(
            'You are at corridor F.'
            '*Damnn i love the smell of EiTI*'
            'You can not go down the stairs from here.'
            'Three big guys are blocking the way.'
            'Also you see two groups which are boys and girls.'
            '*I can talk to them, they seem friendly*'
            'You are near the big head monument.'
            'It''s huge and scary. There is someone standing.'
            'and looking at you, a guy with a hat.'
            'Hints: '
            'type: talk boys group'
            'type: talk girls group'
            'type: talk guy with a hat'
        ).
    corridorF floor: 'FirstFloor'.
    corridorF addNeighbor: 'lecture 133'; addNeighbor: 'corridor E'; addNeighbor: 'right corridor'.
    corridorF addPerson: 'boys group'; addPerson: 'girls group'; addPerson: 'guy with a hat'.


    rightCorridor := Location new.
    rightCorridor name: 'right corridor'.
    rightCorridor descriptionFromLines: #(
            'You are in the right corridor.'
            'You are smelling something extraordinary.'
            '*wow there is a mouse in the bin*'
            '*...what are you looking at*'
            'Hint: '
            'type: talk mouse'
        ).
    rightCorridor floor: 'FirstFloor'.
    rightCorridor addNeighbor: 'corridor F'; addNeighbor: 'right elevator'.
    rightCorridor addPerson: 'mouse'.


    self registerLocation: lecture133.
    self registerLocation: corridorF.
    self registerLocation: rightCorridor.

! !