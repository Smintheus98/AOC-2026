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

table-add: function [
    tbl [map!]
    key [string!]
    value [pair! block!]
] [
    tbl/:key: case [
        pair! = type? value     [value]
        pair! = type? tbl/:key  [tbl/:key]
        none? tbl/:key          [reduce [ value ]]
        block! = type? tbl/:key [append/only tbl/:key value]
        true                    [cause-error 'user 'message "Unhandeled case found!" none]
    ]
]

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
                (table-add res name as-pair to-integer x to-integer y) ; put the position into the map
            | copy x number "," copy y number space "from" space copy a identifier ; match "-123,+456 from A"
                (table-add res name compose [(a) + (as-pair to-integer x to-integer y)]) ; put a block with unknown variable into the map
                (table-add res a compose [(name) - (as-pair to-integer x to-integer y)]) ; put its counter argument to the map
            | "between" space copy a identifier space "and" space copy b identifier ; match "between A and B"
                (table-add res name compose [(a) - (b) / 2 + (b)]) ; put a block of unknown variables into the map
                (table-add res a compose [(name) - (b) * 2 + (b)]) ; put a block of unknown variables into the map
                (table-add res b compose [(name) - (a) * 2 + (a)]) ; put a block of unknown variables into the map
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
    avoid: either rec [avoid][copy []]
    if find avoid key [return none]

    if any [none? tbl/:key  pair! = type? tbl/:key] [
        return tbl/:key
    ]
    ; else block!
    foreach args tbl/:key [
        write-back: true
        forall args [
            if string! = type? first args [
                args/1: evaluate/rec tbl first args append copy avoid key
                if args/1 = none [write-back: false break]
            ]
            if none? first args [write-back: false break]
        ]
        if write-back [return tbl/:key: do args]
    ]
    return none
]

main: does [
    tbl: to-table read/lines get-input-file

    probe tbl
    ;print evaluate tbl "SHOVEL"
    print evaluate tbl "X"
]

main
quit
