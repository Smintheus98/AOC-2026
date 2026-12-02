Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

waypoint-pattern: "roygbv"

calc-distance: function [
    program [string!]
    return: [integer!]
] [
    distance: 0
    pos: waypoint-pattern

    foreach ch program [
        next-pos: find waypoint-pattern ch

        ; all of the following calculations are equivalent!
        ; Note that `//` scales the first argument by the second
        ; so the result is positive, and even by the means, we require it!
        ;dist: ((next-pos-index - pos-idx + pattern-len) - 1) % pattern-len + 1
        ;dist: ((next-pos-index - pos-idx) - 1) // pattern-len + 1
        ;dist: idx-mod (next-pos-index - pos-idx)  pattern-len

        dist: idx-mod (index? next-pos) - (index? pos)  length? waypoint-pattern
        distance: distance + dist

        pos: next-pos
    ]
    distance
]

main: does [
    data: read/lines get-input-file

    foreach program data [
        print calc-distance program
    ]
]

main
quit
