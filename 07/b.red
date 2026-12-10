Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

character: charset [#"A" - #"Z"]
identifier: [some character]
digit: charset [#"0" - #"9"]
number: [[ "+" | "-" | "" ] some digit]

to-table: function [
    raw [block!] {block! of lines (string!)}
    return: [map!]
] [
    res: copy #[]
    foreach line raw [
        parse line [
            copy name some identifier ; copy identifier at the front into variable `name`
            space "is" space          ; next word always is "is"
            [ "at" space copy x number "," copy y number ; match "at 123,456"
                (res/:name: as-pair to-integer x to-integer y) ; put the position into the map
            | copy x number "," copy y number space "from" space copy a identifier ; match "-123,+456 from A"
                (res/:name: compose [(a) + (as-pair to-integer x to-integer y)]) ; put a block with unknown variable into the map
            | "between" space copy a identifier space "and" space copy b identifier ; match "between A and B"
                (res/:name: compose [(a) - (b) / 2 + (b)]) ; put a block of unknown variables into the map
            ]
        ]
    ]
    return res
]

evaluate: function [
    tbl [map!]
    key [string!]
    /rec avoid [block!]
    return: [pair! none!]
] [
    if any [none? tbl/:key  pair! = type? tbl/:key] [
        return tbl/:key
    ]
    ; else block!
    args: tbl/:key
    forall args [
        if string! = type? first args [
            args/1: evaluate tbl first args append avoid key
        ]
    ]
    tbl/:key: do tbl/:key
]

main: does [
    tbl: to-table read/lines get-input-file

    probe tbl
    print evaluate tbl "SHOVEL"
]

main
quit
