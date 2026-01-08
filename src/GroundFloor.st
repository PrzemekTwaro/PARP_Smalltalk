!GameState methodsFor: 'world building'!

buildGroundFloor
    | coatroom ugly_corridor caffe library amplitron_club cisco_academy nice_mens_toilet
    talkMarkAfterPurchase talkKarlSecond
    talkLibrarianAfterPayment talkCleaningLadyAfterHelp |


" COATROOM "

    coatroom := Location new.
    coatroom name: 'coatroom'.
    coatroom descriptionFromLines: #(
        'You stand in front of the coatroom.'
        'There is an ugly corridor to your left.'
        'You can go to the right elevator from here.'
        'It shows it''s on the 28th floor... *Hmmm... weird...*'
        'Your friend Jack is coming your way.'
    ).
    coatroom floor: 'GroundFloor'.
    coatroom addNeighbor: 'right elevator'; addNeighbor: 'ugly corridor'.
    coatroom addPerson: 'Jack'.

    self onTalkTo: 'Jack' put: [:gs |
        Dialog printDialog: 'You: Hi, how you doin?'.
        Dialog printDialog: 'Jack: I need coffee...'.
    ].

" UGLY CORRIDOR "

    ugly_corridor := Location new.
    ugly_corridor name: 'ugly corridor'.
    ugly_corridor descriptionFromLines: #(
        'You''re in the ugly corridor.'
        'It ends with a coatroom on one side, and with a cisco academy on the other side.'
        'You can go to the library from here.'
        'There is a nice men''s toilet next to the library.'
        'You see a group of first year students sweating about ARKO x86 kolos.'
        '*Damn. Being here makes me depressed...*'
        'There is the amplitron club and the new caffe down the hall.'
        '*Should I get some food?*'
    ).
    ugly_corridor floor: 'GroundFloor'.
    ugly_corridor addNeighbor: 'coatroom'; addNeighbor: 'cisco academy'.
    ugly_corridor addNeighbor: 'library'; addNeighbor: 'caffe'.
    ugly_corridor addNeighbor: 'amplitron club'; addNeighbor: 'nice mens toilet'.

" CAFFE "

    caffe := Location new.
    caffe name: 'caffe'.
    caffe descriptionFromLines: #(
        'You''re in the caffe.'
        'Doors to the ugly corridor are behind you.'
        '*Them prices are not bad...*'
        '*I wonder for how long*'
        'You see your friend Mark hungrily looking at the sandwiches.'
        'The cashier behind the counter is looking at you.'
    ).
    caffe floor: 'GroundFloor'.
    caffe addNeighbor: 'ugly corridor'.
    caffe addPerson: 'Mark'; addPerson: 'cashier'.

    talkMarkAfterPurchase := [:gs |
        Dialog printDialog: 'Mark: Hi!'.
        gs
    ].

    self onTalkTo: 'Mark' put: [:gs |
        | choice sandwichPrice |

        Dialog printDialog: 'You: What''s up Mark?'.
        Dialog printDialog: 'Mark: Dude, I left my wallet at home and I''m starving. Can you get me a sandwich? I will give you the money back... sometime... probably.'.
        Dialog printDialog: 'You: Let me check my wallet...'.

        Transcript show: 'You have ', gs money printString, ' zl.'; cr.

        sandwichPrice := 10.
        Transcript show: 'The sandwich is ', sandwichPrice printString, ' zl...'; cr; cr.

        Transcript show: '1. Buy Mark the sandwich'; cr.
        Transcript show: '2. Don''t buy him a sandwich'; cr.

        choice := Dialog getChoiceFrom: 1 to: 2.

        (gs money >= sandwichPrice and: [ choice = 1 ]) ifTrue: [
            Dialog printDialog: '*I don''t want him to starve, I guess.*'.
            Dialog printDialog: 'You: There you go. Here is your sandwich.'.
            Dialog printDialog: 'Mark: Dude, you''re awesome. Thanks bro!'.

            gs spendMoney: sandwichPrice.
            gs addRespect: 10.

            gs updateTalk: 'Mark' with: talkMarkAfterPurchase.

        ] ifFalse: [
            Dialog printDialog: 'You: Sorry, I can''t afford it...'.
            Dialog printDialog: 'Mark: Seriously man!?'.
            gs addRespect: -2.
        ].
    ].

    self onTalkTo: 'cashier' put: [:gs |
        | sandPrice hotPrice sugarPrice choice itemToBuy price |

        Dialog printDialog: 'Cashier: What would you like to buy?'.

        sandPrice := 10.
        hotPrice := 7.
        sugarPrice := 5.

        Transcript show: '1. Sandwich (', sandPrice printString, ' zl)'; cr.
        Transcript show: '2. Hotdog (', hotPrice printString, ' zl)'; cr.
        Transcript show: '3. Sugar (', sugarPrice printString, ' zl)'; cr.
        Transcript show: 'Enter your choice:'; cr.

        choice := Dialog getChoiceFrom: 1 to: 3.

        choice = 1 ifTrue: [
            itemToBuy := Item newNamed: 'sandwich'.
            price := sandPrice
        ].

        choice = 2 ifTrue: [
            itemToBuy := Item newNamed: 'hotdog'.
            price := hotPrice
        ].

        choice = 3 ifTrue: [
            itemToBuy := Item newNamed: 'sugar'.
            price := sugarPrice
        ].

        (choice between: 1 and: 3) ifTrue: [
            (gs spendMoney: price) ifTrue: [
                gs inventory add: itemToBuy.
                Dialog printDialog: 'Cashier: Here you go.'.
            ] ifFalse: [
                Dialog printDialog: 'Cashier: You don''t have enough money!'.
            ].
        ] ifFalse: [
            Dialog printDialog: 'Cashier: We don''t have it.'.
        ].
    ].


" AMPLITRON CLUB "

    amplitron_club := Location new.
    amplitron_club name: 'amplitron club'.
    amplitron_club descriptionFromLines: #(
        'You''re in the amplitron club.'
        'There is a door to the ugly corridor.'
        'People are chilling, listening to music.'
        'You see a friend Karl waving at you.'
        'You should talk to him.'
    ).
    amplitron_club floor: 'GroundFloor'.
    amplitron_club addNeighbor: 'ugly corridor'.
    amplitron_club addPerson: 'Karl'.


    talkKarlSecond := [:gs |
        Dialog printDialog: 'Karl: Hi!'.
        gs
    ].

    self onTalkTo: 'Karl' put: [:gs |
        Dialog printDialog: 'You: What''s up Karl?'.
        Dialog printDialog: 'Karl: I have the 20 zl which I owe you. Here, take it.'.
        gs addMoney: 20.
        Dialog printDialog: 'You: Oh, thanks!'.
        gs updateTalk: 'Karl' with: talkKarlSecond.
    ].


" CISCO ACADEMY "

    cisco_academy := Location new.
    cisco_academy name: 'cisco academy'.
    cisco_academy descriptionFromLines: #(
        'You''re by the cisco academy.'
        'There is an ugly corridor to your right.'
        'You can go to the left elevator from here.'
        'It shows it''s on the -|_th floor...'
        'Nothing interesting here...'
    ).
    cisco_academy floor: 'GroundFloor'.
    cisco_academy addNeighbor: 'ugly corridor'; addNeighbor: 'left elevator'.


" LIBRARY "
    library := Location new.
    library name: 'library'.
    library descriptionFromLines: #(
        'You''re in the library.'
        'There is a door to the ugly corridor.'
        'The librarian looks at you as if something is really off...'
        '*Is it because of those 10 books from last year, which I have never returned?*'
        '*I''m pretty sure I lost them all. I should probably pay the fee...*'
    ).
    library floor: 'GroundFloor'.
    library addNeighbor: 'ugly corridor'.
    library addPerson: 'librarian'.


talkLibrarianAfterPayment := [:gs |
    Dialog printDialog: 'Librarian: Shhh... this is a library.'.
    gs
].

self onTalkTo: 'librarian' put: [:gs |
    | choice price newPrice |

    price := gs libraryPrice.

    Dialog printDialog: 'You: Good afternoon ma''am. I would like to pay the fees for the books I never returned. You see... the thing is I''ve lost them.'.
    Dialog printDialog: 'Librarian: Finally!!! You should have done it a long time ago mister. It''s gonna be ', price printString, ' zl. Better pay now because the fine is going up real fast.'.

    Transcript show: '1. Pay the fine'; cr.
    Transcript show: '2. Don''t pay the fine'; cr.

    choice := Dialog getChoiceFrom: 1 to: 2.

    (gs money >= price and: [ choice = 1 ]) ifTrue: [
        gs spendMoney: price.
        Dialog printDialog: 'You: Here you go.'.
        Dialog printDialog: '*Holy cow I am BROKE*'.
        gs addRespect: 20.

        (gs allLocations at: 'library') descriptionFromLines: #(
            'You''re in the library.'
            'There is a door to the ugly corridor.'
        ).
        gs updateTalk: 'librarian' with: talkLibrarianAfterPayment.
    ] ifFalse: [
        Dialog printDialog: 'You: Oh I am so sorry, I don''t have this much money.'.
        newPrice := price + 50.
        gs updateLibraryPrice: newPrice.
        Dialog printDialog: 'Librarian: You better bring it soon. Next time it is going to be ', newPrice printString, '.'.
    ].
    ].

" NICE MENS TOILET "

    nice_mens_toilet := Location new.
    nice_mens_toilet name: 'nice mens toilet'.
    nice_mens_toilet descriptionFromLines: #(
        'You''re in the nice looking men''s toilet.'
        'You can go back to the ugly corridor from here.'
        'You can hear the cleaning lady screaming in a cabin.'
        'Not the one you''ve destroyed before though.'
        'cleaning lady: Oh my God, It won''t flush... it won''t go down!'
        '               what should I do now. I need somebody strong'
        '               who could unclog this toilet!'
    ).
    nice_mens_toilet floor: 'GroundFloor'.
    nice_mens_toilet addNeighbor: 'ugly corridor'.
    nice_mens_toilet addPerson: 'cleaning lady'.


    talkCleaningLadyAfterHelp := [:gs |
        Dialog printDialog: 'cleaning lady: Thank you very much, good man!'.
        gs
    ].

    self onTalkTo: 'cleaning lady' put: [:gs |
        Dialog printDialog: 'You: I''m something of a strong boy myself, you know.'.
        Dialog printDialog: 'cleaning lady: Oh, please help me to unclog the toilet!'.
        Dialog printDialog: 'You: Will do, ma''am. Don''t you worry.'.
        Dialog printDialog: 'You got down to it like a superhero.'.
        Dialog printDialog: 'Unfortunatelly, a group of your friends saw you getting hit by a splashing toilet water.'.

        gs addRespect: -20.

        Dialog printDialog: 'Unwavered with this occurance you continue your mission.'.
        Dialog printDialog: 'toilet: splash'.
        Dialog printDialog: 'toilet: splash'.
        Dialog printDialog: 'toilet: splash'.
        Dialog printDialog: 'toilet: whooooooosh *SUCCESS*'.
        Dialog printDialog: 'cleaning lady: Thank you very much, good man!'.

        gs addRespect: 50.

        (gs allLocations at: 'nice mens toilet') descriptionFromLines: #(
            'The toilet is finally clean.'
            'There is no water on the floor anymore.'
            'You feel oddly proud of yourself.'
        ).

        gs updateTalk: 'cleaning lady' with: talkCleaningLadyAfterHelp.
    ].

    self registerLocation: coatroom.
    self registerLocation: ugly_corridor.
    self registerLocation: caffe.
    self registerLocation: library.
    self registerLocation: amplitron_club.
    self registerLocation: cisco_academy.
    self registerLocation: nice_mens_toilet.
! !