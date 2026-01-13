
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
        Transcript show: 'type:'.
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

    self onTalkTo: 'mouse' put: [:gs | | choice |
        gs addEvent: 'talked_to_mouse'.

        (gs allLocations at: 'restroom' ifAbsent: [nil]) ifNotNil: [:rest |
            (rest people includes: 'rat') ifTrue: [
                rest descriptionFromLines: #(
                    'You enter the restroom.'
                    'There is a rat in the corner.'
                    'Perhaps this is a friend of that mouse from the first floor.'
                    'type: talk rat'
                    'type: kick rat'
                )
            ] ifFalse: [
                rest descriptionFromLines: #(
                    'You enter the restroom.'
                    'It''s empty and quiet. The rat is gone.'
                )
            ]
        ].
        Dialog printDialog: 'Mouse: welcome dear student I am mouse Ratatouille'.
        Dialog printDialog: 'Mouse: I see you are in need of some help'.
        Dialog printDialog: 'You: yes, I need to talk to the dean'.
        Dialog printDialog: 'Mouse: interesting I will sell you something that is extraordinary'.
        Dialog printDialog: 'Mouse: Only for 10zl, DEAL??'.
        Transcript show: '1. Buy it'; cr; show: '2. no wayy its a scam'; cr.
        choice := Dialog getChoiceFrom: 1 to: 2.
        choice = 1 ifTrue: [
            (gs money >= 10) ifTrue: [
                Dialog printDialog: 'Mouse: here you go. You received a bottle of water.'.
                gs spendMoney: 10.
                gs inventory add: (Item newNamed: 'water bottle').
                gs updateTalk: 'mouse' with: [:g |
                    Dialog printDialog: 'Mouse: I am the Guardian of this faculty.'.
                ].
            ] ifFalse: [ Dialog printDialog: 'Mouse: you dont have enough money poor creature.' ].
        ] ifFalse: [ Dialog printDialog: 'Mouse: You lost a great deal, FUCK YOU human.' ].
    ].

"Corridor E"

    corridorE := Location new.
    corridorE name: 'corridor E'.
    corridorE floor: 'FirstFloor'.
    corridorE descriptionFromLines: #(
        'You are standing near the dean''s office.'
        'You can go to the mens toilet, corridor F or corridor D.'
        'You see a student with cool glasses nearby.'
        'Hint:'
        'type: talk student'
    ).
    corridorE addNeighbor: 'corridor D'; addNeighbor: 'corridor F'; addNeighbor: 'deans office'; addNeighbor: 'mens toilet'.
    corridorE addPerson: 'student'.

    self onTalkTo: 'student' put: [:gs |
        Dialog printDialog: 'You: The dean''s office is closed, do you know when it will open?'.
        Dialog printDialog: 'Student: Listen carefully if you want to get in there tonight.'.
        Dialog printDialog: 'Student: You need to make some friends and by friends I mean respect.'.
        Dialog printDialog: 'Student: or start screaming ''Szanowna Magnificiencjo'' in front of the dean''s office'.
        Dialog printDialog: 'You: thanks for the tip!'.
        gs updateTalk: 'student' with: [:g | Dialog printDialog: 'Student: hey bro, have a nice day!'].
    ].

"Dean Office"
    deansOffice := Location new.
    deansOffice name: 'deans office'; floor: 'FirstFloor'.
    deansOffice descriptionFromLines: #(
        'You are in the dean office.'
        'The dean is sitting at his desk, looking at you'
        'You can try talk to him'
    ).
    deansOffice addNeighbor: 'corridor E'.
    deansOffice lockedMessage: 'The door is locked. You need to have at least 100 respect points.'.
    deansOffice canEnter: [:gs | gs respect >= 100].
    deansOffice addPerson: 'dean'.

    self onTalkTo: 'dean' put: [:gs |
        Dialog printDialog: 'Dean: Well, well , well who do we have here.'.
        Dialog printDialog: 'You: Hello sir, I would like to discuss the email on outlook.'.
        Dialog printDialog: 'Dean: oh shit, fucking OUTLOOK I HATE IT!'.
        Dialog printDialog: 'Dean: sit and drink with me, you busted your ass for it'.
        Dialog printDialog: 'He poured you a glass of ''Duch Puszczy''.'.
        Dialog printDialog: 'You: Heh, who am I to refuse?'.
        Dialog printDialog: '------------------------------------------'.
        Dialog printDialog: 'What a beautiful day on EiTI..'.
    ].

"Mens toilet"

    mensToilet := Location new.
    mensToilet name: 'mens toilet'.
    mensToilet floor: 'FirstFloor'.
    mensToilet descriptionFromLines: #(
        'You see group of guys minding their business, interact with them.'
        'You see freshman who is standing in the queue to cabin.'
        'You can go to the corridor E.'
        'Hint: '
        'type: talk toilet guys'
        'type: talk freshman'
    ).
    mensToilet addNeighbor: 'corridor E'.
    mensToilet addPerson: 'freshman'; addPerson: 'toilet guys'.

    self onTalkTo: 'freshman' put: [:gs |
        Dialog printDialog: 'Freshman: Dou you have toilet paper? I NEED IT please help me.'.
        (gs inventory anySatisfy: [:it | it name = 'toilet paper']) ifTrue: [
            Dialog printDialog: 'You: here take it'.
            Dialog printDialog: 'Freshman: THANK YOU SO MUCH BRO'.
            gs inventory: (gs inventory reject: [:it | it name = 'toilet paper']).
            gs addRespect: 10.
            gs updateTalk: 'freshman' with: [:g | Dialog printDialog: 'Freshman: You are a real savior!'].
        ] ifFalse: [
            Dialog printDialog: 'You: sorry I dont have any'.
            Dialog printDialog: 'Freshman: ....... I will shit myself'.
        ].
    ].

    self onTalkTo: 'toilet guys' put: [:gs | | choice |
        Dialog printDialog: 'Guys: What is the best toilet in EiTI?'.
        Dialog printDialog: 'You: best toilet??'.
        Dialog printDialog: 'Guys: yep choose quickly.'.
        Transcript show: '1. The toilet near dean office'; cr.
        Transcript show: '2. The OG toilet on the ground floor'; cr.
        Transcript show: '3. The small toilet in the basement'; cr.
        choice := Dialog getChoiceFrom: 1 to: 3.
        choice = 1 ifTrue: [ Dialog printDialog: 'Guys: look around man wtf!'. gs addRespect: -5 ].
        choice = 2 ifTrue: [
            Dialog printDialog: 'Guys: OG toilet is the best!'.
            Dialog printDialog: 'Guys: AUAUAUAU'.
            gs addRespect: 10.
            gs updateTalk: 'toilet guys' with: [:g | Dialog printDialog: 'Guys: bro dont block others, we have the urge.'].
        ].
        choice = 3 ifTrue: [
            Dialog printDialog: 'Guys: basement toilet is small and cozy but it is incorrect answer'.
            Dialog printDialog: 'Someone: but the lock is broken there...'.
            Dialog printDialog: 'You: oh damn i didnt know that'.
        ].
    ].


"Corridor D"
    corridorD := Location new.
    corridorD name: 'corridor D'; floor: 'FirstFloor'.
    corridorD descriptionFromLines: #(
        'You are at corridor D.'
        'You can go to lecture 161.'
        'There is a student sitting on the bench.'
        'Hint: '
        'type: talk bench student'
    ).
    corridorD addNeighbor: 'left corridor'; addNeighbor: 'lecture 161'; addNeighbor: 'corridor E'.
    corridorD addPerson: 'bench student'.

    self onTalkTo: 'bench student' put: [:gs |
        Dialog printDialog: 'Student: WATEER WATER.'.
        Dialog printDialog: 'You: What happened?'.
        Dialog printDialog: 'Student: I had the BEST party in my life but right now I have a hangover.'.
        Dialog printDialog: 'Student: pls give me some water.'.
        (gs inventory anySatisfy: [:it | it name = 'water bottle']) ifTrue: [
            Dialog printDialog: 'You: here you go bro.'.
            Dialog printDialog: 'Student: THANK YOU. Here take this.'.
            Dialog printDialog: 'You got a bag of flour.'.
            gs inventory: (gs inventory reject: [:it | it name = 'water bottle']).
            gs inventory add: (Item newNamed: 'bag of flour').
            gs addRespect: 10.
            gs updateTalk: 'bench student' with: [:g |
                Dialog printDialog: 'Student: give me some peace bro.'.
                Dialog printDialog: 'Student: I am dreaming about STUDIA 4 site.'.
            ].
        ] ifFalse: [
            Dialog printDialog: 'You: sorry I dont have any.'.
            Dialog printDialog: 'Student: Sahara damn... I will die here.'.
        ].
    ].

"Lecture 161"

    lecture161 := Location new.
    lecture161 name: 'lecture 161'; floor: 'FirstFloor'.
    lecture161 descriptionFromLines: #(
        'You are in lecture 161.'
        '*differential equations and integrals..uh what a nightmare*'
        'There is a girl near the door.'
        'You can go to the corridor D.'
        'Hint: '
        'type: talk girl 161'
    ).
    lecture161 addNeighbor: 'corridor D'.
    lecture161 addPerson: 'girl 161'.

    self onTalkTo: 'girl 161' put: [:gs |
        Dialog printDialog: 'Girl: psss do you have a phone charger?'.
        Dialog printDialog: 'You: maybe...'.
        Dialog printDialog: 'Girl: I really need it, my battery is dying.'.
        Dialog printDialog: 'Girl: My firm is making the best hooch in the city but i cant call my clients without my phone.'.
        Dialog printDialog: 'Girl: dont fuck with me.'.
        Dialog printDialog: 'You: chill I will check my bag.'.
        (gs inventory anySatisfy: [:it | it name = 'phone charger']) ifTrue: [
            Dialog printDialog: 'You: here you go.'.
            Dialog printDialog: 'Girl: nice lets make some money.'.
            gs inventory: (gs inventory reject: [:it | it name = 'phone charger']).
            gs addRespect: 10.
            gs updateTalk: 'girl 161' with: [:g | Dialog printDialog: 'Girl: it was a pleasure doing business with you.'].
        ] ifFalse: [
            Dialog printDialog: 'You: sorry no can do.'.
            Dialog printDialog: 'Girl: you will regret it ..'.
            gs addRespect: -5.
        ].
    ].

"Left Corridor"
    leftCorridor := Location new.
    leftCorridor name: 'left corridor'; floor: 'FirstFloor'.
    leftCorridor descriptionFromLines: #(
        'You are near left elevator.'
        'There are many students here but'
        'Telekomuna group just teleported here.'
        '*oh man I need to be sneaky beaky or I will never get through them*'
        'You can go to the corridor D'
        'or you can go to the womens toilet or left elevator'
    ).
    leftCorridor addNeighbor: 'corridor D'; addNeighbor: 'left elevator'; addNeighbor: 'womens toilet'.
    leftCorridor addObject: (Item newNamed: 'pen').

"Womans toilet"
    womensToilet := Location new.
    womensToilet name: 'womens toilet'; floor: 'FirstFloor'.
    womensToilet descriptionFromLines: #(
        'You are in the women''s toilet.'
        'Someone is in the cabin, you can say something.'
        'but do it in a girl''s voice.'
        'You can leave the toilet.'
        'Hint: '
        'type: talk cabin occupant'
    ).
    womensToilet addNeighbor: 'left corridor'.
    womensToilet addPerson: 'cabin occupant'.

    self onTalkTo: 'cabin occupant' put: [:gs |
        Dialog printDialog: 'You: hii, how long??'.
        Dialog printDialog: 'Cabin occupant: Ughh, forever...'.
        Dialog printDialog: 'Cabin occupant: take it and get out of here!'.
        Dialog printDialog: '..something just hit your leg.'.
        Transcript show: 'You received a toilet paper'; cr.
        gs inventory add: (Item newNamed: 'toilet paper').
        gs updateTalk: 'cabin occupant' with: [:g |
            Transcript show: 'Some girl entered the toilet and started screaming at you.'; cr.
            Transcript show: 'You must quickly leave the toilet.'; cr.
        ].
    ].

    self registerLocation: lecture133.
    self registerLocation: corridorF.
    self registerLocation: rightCorridor.
    self registerLocation: corridorE.
    self registerLocation: mensToilet.
    self registerLocation: corridorD.
    self registerLocation: lecture161.
    self registerLocation: leftCorridor.
    self registerLocation: womensToilet.
    self registerLocation: deansOffice.

! !