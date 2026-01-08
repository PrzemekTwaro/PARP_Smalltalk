
!GameState methodsFor: 'world building'!

buildFirstFloor
    | lecture133 corridorF corridorE corridorD leftCorridor rightCorridor
      womensToilet mensToilet lecture161 deansOffice |

" Lecture 133 "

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

    self onTalkTo: 'student 133' put: [:gs |
        Dialog printDialog: 'Student: You know what, I think I''m done with this class.'.
        Dialog printDialog: 'Student: It is sooo boring, most people can''t take it anymore.'.
        Dialog printDialog: 'You: Yeah, I totally agree with you.'.
        Dialog printDialog: 'You: Bro I got this weird message from our faculty, look.'.
        Dialog printDialog: 'Student: Oh damn, It doesn''t look good. Better go talk to the Dean bro...'.
    ].


"Corridor F"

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

    self onTalkTo: 'boys group' put: [:gs |
        Dialog printDialog: 'You: Hey guys, what are you doing here?'.
        Dialog printDialog: 'Boys: We are watching video of a dog playing a piano.'.
        Dialog printDialog: 'Boys: Sure, come watch with us!'.
        gs addRespect: 5.
        gs updateTalk: 'boys group' with: [:g |
            Dialog printDialog: 'Boys: Wait don''t interrupt the video.'.
        ].
    ].


    self onTalkTo: 'girls group' put: [:gs |
        Dialog printDialog: 'You: Heyy girls'.
        Dialog printDialog: 'Girls: What do you want? What year you are??'.
        stdin nextLine.
        Dialog printDialog: 'Girls: pfff get out of here.'.
    ].

    self onTalkTo: 'guy with a hat' put: [:gs |
        Dialog printDialog: 'Hat guy: You know that if you kiss the monument in the forehead..'.
        Dialog printDialog: 'Big Head Monument: ...'.
        Dialog printDialog: 'Hat guy: you will do great on your next exam.'.
        Dialog printDialog: 'You: ehhhh, such bullshit.'.
        Dialog printDialog: 'Hat guy: hehe (started vanishing)'.
    ].

"Right corridor"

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


"Corridor E"

    corridorE := Location new.

"Dean Office"
    deansOffice := Location new.

"Mens toilet"

    mensToilet := Location new.


"Corridor D"
    corridorD := Location new.

"Lecture 161"
    lecture161 := Location new.

"Left Corridor"
    leftCorridor := Location new.


"Womans toilet"
    womansToilet := Location new.


    self registerLocation: lecture133.
    self registerLocation: corridorF.
    self registerLocation: rightCorridor.

! !