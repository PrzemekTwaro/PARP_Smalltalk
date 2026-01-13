# Smalltalk_game


## Authors
 - Przemysław Twarowski
 - Mateusz Piasecki
 - Cezary Jankowski


 ## The plot
You are an EiTI student who just woke up after the lecture. You got an email from the dean that you are removed from the students roll. Your goal is to find the dean and talk to him, but to do that you have to gain enough respect points.

## Quests to do
1. Watch the video with a group of boys
2. Give toilet paper to a freshman
3. Talk with the boys in the toilet
4. Give water to thirsty student
5. Lend a phone charger to a girl
6. Pay the library fee
7. Buy your friend a sandwich
8. Help the cleaning lady
9. Get rid of rat from the restroom
10. Complete the waffle task
11. Help Tobias log into the lab computer


## Instructions

    go place -> go to the place
    take object -> to take an object to your inventory
    look -> to look around you
    talk person -> to talk to a person
    show respect -> to see how many respect points you have
    show money -> to see how much money you have
    show map -> to see the map of the current floor
    inventory -> to see your current inventory
    instructions -> available instructions


## Map
```
- first_floor
                        [left_elevator]     [lecture_161]    [mens_toilet]   [lecture_133]   [right_elevator]
       [womens_toilet]--[left_corridor]-----[corridor_D]-----[corridor_E]----[corridor_F]-----[right_corridor]
                                                             [deans_office]

- ground_floor
                            [caffe] [amplitron_club]    [nice_mens_toilet] [library]
   [left_elevator]                                                                           [right_elevator]
   [cisco_academy]--------------------------------[ugly_corridor]----------------------------[coatroom]

- basement
       [left_elevator]                  [wrs]                                         [right_elevator]
       [left_wing]-----[corridor_A]-----[corridor_B]----[corridor_C]---[chill_zone]---[right_wing]
                                        [lab_09]        [restroom]
```

## How to start

    - install gst

    ```
    cd src/

    gst main.st

    ```
