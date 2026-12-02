Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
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

        dist: idx-mod (index? next-pos) - (index? pos)  length? waypoint-pattern
        distance: distance + dist

        pos: next-pos
    ]
    distance
]

reorder: function [
    program [string!]
    return: [string!]
] [
    order: head reverse next copy waypoint-pattern
    tbl: to-count-table program

    ; write reordered string to keep the primary solver from part a.
    ; even though, this now allows for a simpler and faster solution!
    res: copy ""
    foreach c order [
        append/dup  res  c  any [tbl/:c 0]
        ; use 0 for `none` to get no replications
    ]
    res
]

main: does [
    data: read/lines get-input-file

    foreach program data [
        reordered-program: reorder program
        print calc-distance reordered-program
    ]
]

main
quit
