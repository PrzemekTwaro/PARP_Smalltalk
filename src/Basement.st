!GameState methodsFor: 'world building'!

buildBasement
    | right_wing chill_zone corridor_C restroom corridor_B wrs lab_09 corridor_A
    left_wing talkBaldGuyRewarded talkWrsGirlQuest talkWrsGirlFinished talkTobiasQuest
    talkTobiasFull handleTobiasResponse |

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
        | choice hasWaffleQuest |
        Dialog printDialog: 'You: Hey, how are you doing?'.
        (gs respect < 50) 
        ifTrue: [ Dialog printDialog: 'cool guy: What do you want?' ]
        ifFalse: [ Dialog printDialog: 'cool guy: Yoooo man. Good.' ].
        Transcript show: '1. Have you heard what Mariusz Zajac said about probability today?'; cr.
        Transcript show: '2. When does the lecture start?'; cr.

        hasWaffleQuest := gs hasEvent: 'waffleQuest'.
        
        hasWaffleQuest ifTrue: [
            Transcript show: '3. Do you know where can I find ingredients for waffles?'; cr.
            choice := Dialog getChoiceFrom: 1 to: 3.
        ] ifFalse: [
            choice := Dialog getChoiceFrom: 1 to: 2.
        ].

        choice = 1 ifTrue: [
            Dialog printDialog: 'You: Have you heard what Mariusz Zajac said about probability today? It was so fascinating.'.
            Dialog printDialog: 'You: I believe that everyone could gain valuable knowledge from him.'.
            Dialog printDialog: 'cool guy: Man, the only thing I know is that probability of you being kicked out of this school is high.'.
            gs addRespect: -1.
        ].

        choice = 2 ifTrue: [
            Dialog printDialog: 'You: When does the lecture start?'.
            Dialog printDialog: 'cool guy: I don''t know man. Probably tomorrow.'.
        ].

        (choice = 3 and: [hasWaffleQuest]) ifTrue: [
            Dialog printDialog: 'You: Do you know where I can find ingredients for waffles?'.
            Dialog printDialog: 'cool guy: Yeah my friend has some flour.'.
            Dialog printDialog: 'cool guy: We were supposed to use it yesterday but we didn''t, so you can take it.'.
            Dialog printDialog: 'cool guy: He is on the first floor, corridor D.'.
            Dialog printDialog: 'You: Thanks.'.
            Dialog printDialog: 'cool guy: No problem, also if I were you, I would keep few meters'' distance from him.'.
        ].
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
    corridor_C addPerson: 'bald guy'.

    talkBaldGuyRewarded := [:gs |
        (gs hasEvent: 'ratKicked') 
            ifTrue: [ Dialog printDialog: 'bald guy: Once again, thank you.' ]
            ifFalse: [ Dialog printDialog: 'bald guy: Thank you, but dont show near me.' ].
    ].

    self onTalkTo: 'bald guy' put: [:gs |
        (gs hasEvent: 'ratKicked') ifTrue: [
            Dialog printDialog: 'bald guy: Thank you. I was always scared of rats.'.
            gs addRespect: 10.
            gs updateTalk: 'bald guy' with: talkBaldGuyRewarded.
        ] ifFalse: [
            (gs hasEvent: 'talked_to_rat') ifTrue: [
                Dialog printDialog: 'bald guy: I heard that you spoke to that rat. You sick weirdo.'.
                gs addRespect: 5.
                gs updateTalk: 'bald guy' with: talkBaldGuyRewarded.
            ] ifFalse: [
                Dialog printDialog: 'You: Is there a queue to the toilet?'.
                Dialog printDialog: 'bald guy: Yeah I want to use it but there is a rat.'.
            ].
        ].
    ].



" RESTROOM "

    restroom := Location new.
    restroom name: 'restroom'.
    restroom descriptionFromLines: #(
        'You enter the restroom.'
        'There is a rat in the corner'
        'type: kick rat'
    ).
    restroom floor: 'Basement'.
    restroom addNeighbor: 'corridor C'.
    restroom addPerson: 'rat'.
    restroom addObject: (Item newNamed: 'piece of paper').

    self onTalkTo: 'rat' put: [:gs |
    (gs hasEvent: 'talked_to_mouse') 
        ifTrue: [
            Dialog printDialog: 'You: Hey, I have some money and I was wondering if you...'.
            Dialog printDialog: 'Rat: SQUEAK!!!!'.
            Dialog printDialog: 'The Rat runs out of the restroom. You hear a scream of the bald guy!'.

            gs addEvent: 'talked_to_rat'.
            (gs allLocations at: 'restroom') description: 'You enter the restroom. It''s empty and quiet.'.
            (gs allLocations at: 'restroom') removePerson: 'rat'.
        ]
        ifFalse: [
            Transcript show: 'Why would you try talking to a rat???'; cr.
        ]
    ].


" CORRIDOR B "


    corridor_B := Location new.
    corridor_B name: 'corridor B'.
    corridor_B descriptionFromLines: #(
        'You are in the corridor B.'
    ).
    corridor_B floor: 'Basement'.
    corridor_B addNeighbor: 'corridor C'; addNeighbor: 'corridor A'; addNeighbor: 'wrs'; addNeighbor: 'lab 09'.



" WRS "
    wrs := Location new.
    wrs name: 'wrs'.
    wrs descriptionFromLines: #(
        'You enter wrs.'
        'A wrs girl is going in your direction'
        'type: talk wrs girl'
    ).
    wrs floor: 'Basement'.
    wrs addNeighbor: 'corridor B'.
    wrs addPerson: 'wrs girl'.

    talkWrsGirlFinished := [:gs |
        Dialog printDialog: 'wrs girl: Good job!!!'.
        Dialog printDialog: 'wrs girl: tell everyone about our waffles.'.
    ].

    self onTalkTo: 'wrs girl finished' put: talkWrsGirlFinished.


    talkWrsGirlQuest := [:gs |
        | hasFlour hasSugar hasMilk |
        
        hasFlour := gs inventory anySatisfy: [:item | item name = 'bag of flour'].
        hasSugar := gs inventory anySatisfy: [:item | item name = 'sugar'].
        hasMilk  := gs inventory anySatisfy: [:item | item name = 'rotten milk'].

        (hasFlour and: [hasSugar and: [hasMilk]]) ifTrue: [
            Dialog printDialog: 'wrs girl: oh you managed to find them all.'.
            Dialog printDialog: 'wrs girl: now we can make some waffles.'.
            Transcript show: 'Hint:'; cr.
            Transcript show: 'Type: create waffles'; cr; cr.
        ] ifFalse: [
            Dialog printDialog: 'wrs girl: It looks like you haven''t found all of the ingredients yet.'.
            Dialog printDialog: 'wrs girl: you are missing: '.
            
            hasFlour ifFalse: [ Dialog printDialog: '- flour' ].
            hasSugar ifFalse: [ Dialog printDialog: '- sugar' ].
            hasMilk  ifFalse: [ Dialog printDialog: '- milk' ].
        ].
    ].

    self onTalkTo: 'wrs girl' put: [:gs |
        Dialog printDialog: 'wrs girl: OH YOU ARE FINALLY HERE!!!'.
        Dialog printDialog: 'You: ?'.
        Dialog printDialog: 'wrs girl: TODAY IS WAFFLE DAY! UNFORTUNATELY NO ONE THOUGHT ABOUT BRINGING THE INGREDIENTS.'.
        Dialog printDialog: 'wrs girl: ....I am not even a part of it. Who do you think i am?'.
        Dialog printDialog: 'wrs girl: Just go already. We need milk, sugar and flour.'.

        gs addMoney: 20.

        Dialog printDialog: 'wrs girl: Here! take that money and buy some sugar in the caffe. I dont know where the other ingredients are'.
        Dialog printDialog: '*She has to be on some drugs*'.

        gs addEvent: 'waffleQuest'.
        
        (gs allLocations at: 'wrs') description: 'You enter wrs. The wrs girl is waiting for you.'.

        gs updateTalk: 'wrs girl' with: talkWrsGirlQuest.
    ].


" LAB 09 "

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
    lab_09 addPerson: 'Tobias'.


    handleTobiasResponse := [:gs |
        | choice hasWaffles |
        hasWaffles := gs inventory anySatisfy: [:item | item name = 'waffles'].
        
        Transcript show: '1. Yeah'; cr.
        Transcript show: '2. Ok'; cr.
        Transcript show: '3. Nice'; cr.
        hasWaffles ifTrue: [ Transcript show: '4. (Give him waffles)'; cr ].

        choice := Dialog getChoiceFrom: 1 to: (hasWaffles ifTrue: [4] ifFalse: [3]).

        choice = 1 ifTrue: [ Dialog printDialog: 'You: yeah' ].
        choice = 2 ifTrue: [ Dialog printDialog: 'You: ok' ].
        choice = 3 ifTrue: [ Dialog printDialog: 'You: nice' ].
        
        (choice = 4 and: [hasWaffles]) ifTrue: [
            Dialog printDialog: 'You: Hey, I got you some waffles?'.
            Dialog printDialog: 'Tobias: WHAT?! FOR ME?! Are you serious right now?!'.
            Dialog printDialog: 'Tobias: *grabs the waffles, almost knocking you over*'.
            Dialog printDialog: 'Tobias: Ohhh, these waffles are DELICIOUS!!! Look at them!'.
            Dialog printDialog: 'Tobias: You are the best, you know that? I knew it the moment I saw you.'.
            Dialog printDialog: 'Tobias: We are like... soulmates! Waffle-soulmates! Don''t you think?'.
            Dialog printDialog: 'Tobias: You HAVE to tell me where you got these. No, wait, don''t.'.
            Dialog printDialog: 'Tobias: We should go get waffles together every day. Every. Single. Day.'.
            Dialog printDialog: 'Tobias: I''ll call you at 5 AM tomorrow, okay? We''ll have a waffle-breakfast-meeting!'.
            Dialog printDialog: 'Tobias: Oh... but I don''t feel so good now. My stomach hurts.'.
            Dialog printDialog: 'Tobias: I guess I ate something bad yesterday...'.
            Dialog printDialog: 'Tobias: I have to go, but I WILL be back!'.
            Dialog printDialog: 'Tobias: SEE YOU IN FIVE MINUTES! OR THREE! WAIT FOR ME!'.
            Dialog printDialog: '*Tobias was not seen for a week.*'.

            gs inventory: (gs inventory reject: [:it | it name = 'waffles']).
            gs addEvent: 'tobias_dead'.
            (gs allLocations at: 'lab 09') removePerson: 'Tobias'.
            (gs allLocations at: 'lab 09') description: 'You enter lab 09. This time you don''t see Tobias.'.
            
        ].
        gs. 
    ].

    talkTobiasFull := [:gs |
        Dialog printDialog: 'Tobias: Oh my dear friend.'.
        Dialog printDialog: 'Tobias: How thankfull i am for your support.'.
        Dialog printDialog: 'Tobias: I am here anytime you need me.'.
        Dialog printDialog: 'Tobias: Remember if you need something just say.'.
        Dialog printDialog: 'Tobias: You rescued me.'.

        handleTobiasResponse value: gs.

        (gs hasEvent: 'tobias_dead') ifFalse: [
            Dialog printDialog: 'Tobias: I mean i am really glad that i crossed paths with you.'.
            Dialog printDialog: 'Tobias: Who knew what could happen if i didn''t log in.'.
            Dialog printDialog: 'Tobias: i hope i will never have troubles like this.'.
            Dialog printDialog: 'Tobias: hah! Of corse i will not have any problems with a friend like you'.
            
            handleTobiasResponse value: gs.
        ].

        (gs hasEvent: 'tobias_dead') ifFalse: [
            Dialog printDialog: 'Tobias: You are like a brother to me.'.
            Dialog printDialog: 'Tobias: about brothers, i hope mine will grow up and become like you.'.
            Dialog printDialog: 'Tobias: now he is just 10.'.
            Dialog printDialog: 'Tobias: not like my sister, she is 12'.
            Dialog printDialog: 'Tobias: oh i have a funny story about her.'.
            
            handleTobiasResponse value: gs.
        ].

        (gs hasEvent: 'tobias_dead') ifFalse: [
            Dialog printDialog: 'You: i have to go...'.
        ].
    ].

    talkTobiasQuest := [:gs |
        | pass |
        Dialog printDialog: 'Tobias: Did you find it? Try!'.
        Transcript show: 'Type password: '; cr.
        pass := stdin nextLine. "Pobieranie hasła z konsoli"

        (pass = '1234ABC') ifTrue: [
            Dialog printDialog: 'Tobias: UNBELIEVABLE! You found it!'.
            (gs allLocations at: 'lab 09') description: 'You enter lab 09. Tobias works on his computer.'.
            gs addRespect: 30.
            gs updateTalk: 'Tobias' with: talkTobiasFull.
            talkTobiasFull value: gs.
        ] ifFalse: [
            Dialog printDialog: 'Tobias: ...No, that''s not it.'.
        ].
    ].

    self onTalkTo: 'Tobias' put: [:gs |
        Dialog printDialog: 'You: Something wrong?'.
        Dialog printDialog: 'Tobias: yeah i dont remember my password to the lab computer.'.
        Dialog printDialog: 'Tobias: i had it written on a small piece of paper but i have lost it.'.
        
        (gs allLocations at: 'lab 09') description: 'You enter lab 09. Tobias sits looking at his screen.'.
        gs updateTalk: 'Tobias' with: talkTobiasQuest.
    ].


" CORRIDOR A "

    corridor_A := Location new.
    corridor_A name: 'corridor A'.
    corridor_A descriptionFromLines: #(
        'Oh, that smell is killing you.'
        'You are next to a group of programmers.'
        'I guess you can try talking to them, maybe they know something.'
    ).
    corridor_A floor: 'Basement'.
    corridor_A addNeighbor: 'corridor B'; addNeighbor: 'left wing'.
    corridor_A addPerson: 'programmers'.

    self onTalkTo: 'programmers' put: [:gs |
        (gs hasEvent: 'waffleQuestCompleted') ifTrue: [
            Dialog printDialog: 'You: There are waffles in wrs.'.
            Dialog printDialog: 'programmers: hmmmmm......'.
        ] ifFalse: [
            Dialog printDialog: 'You: Hey, I was wondering what you are you working on. Can you tell me something?'.
            Dialog printDialog: 'programmers: ...'.
            Dialog printDialog: 'You: i see you are not really talkative.'.
            Dialog printDialog: 'programmers: ...'.
            Dialog printDialog: 'You: well...'.
        ].
    ].

" LEFT WING "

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