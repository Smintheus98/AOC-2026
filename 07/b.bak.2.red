Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
    Needs: 'view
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
        true                    [append/only tbl/:key value] ; block! when tbl/:key not empty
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
                (table-add res name compose [(b) - (a) / 2 + (a)]) ; put a block of unknown variables into the map
                (table-add res a compose [(name) - (b) * 2 + (b)]) ; put a block of unknown variables into the map
                ;(table-add res a compose [(b) - (name) * 2 + (name)]) ; put a block of unknown variables into the map
                (table-add res b compose [(name) - (a) * 2 + (a)]) ; put a block of unknown variables into the map
                ;(table-add res b compose [(a) - (name) * 2 + (name)]) ; put a block of unknown variables into the map
            ]
        ]
    ]
    return res
]

contains: function [
    list [block!] elem [block!]
    return: [logic!]
] [
    foreach el list [
        if el = elem [ return true ]
    ]
    return false
]

add-equalities: function [
    tbl [map!]  {modified and returned}
    return: [map!]
] [
    keys: keys-of tbl
    forall keys [
        key: keys/1
        either pair! = type? tbl/:key [
            continue
        ] [ ; block!
            foreach arg copy tbl/:key [
                foreach key2 next keys [
                    if pair! = type? tbl/:key2 [ continue ]
                    if contains tbl/:key2 arg [
                        print ["replacing for" key "and" key2]
                        insert/only tbl/:key reduce [ key2 ]
                        insert/only tbl/:key2 reduce [ key ]
                        break
                    ]
                ]
            ]
        ]
    ]
    tbl
]

comment {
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
}

eval-block: function [
    tbl [map!]
    argument [block!]
    avoid [block!]
    return: [pair! none!]
] [
    forall argument [
        if none? argument/1 [
            return none
        ]
        if string! = type? argument/1 [
            argument/1: evaluate/rec tbl argument/1 avoid
            if none? argument/1 [ return none ]
        ]
    ]
    return do argument
]

evaluate: function [
    tbl [map!]
    key [string!]
    /rec avoid [block!]
    return: [pair! none!]
] [
    avoid: either rec [avoid][copy []]
    if find avoid key [return none]

    val: select tbl key
    either (any [none? val  pair! = type? val]) [ ; trivial value
        return val
    ] [ ; non-trivial value
        foreach arg val [
            ret: eval-block tbl arg append copy avoid key
            unless none? ret [
                return tbl/:key: ret
            ]
        ]
        return tbl/:key: none
    ]
]

try-solve: function [
    argument [block!]
    known [map!]
    return: [pair! none!]
] [
    forall argument [
        if string! = type? argument/1 [
            either val: select known argument/1 [
                argument/1: val
            ] [
                return none
            ]
        ]
    ]
    return do argument
]

bottom-up: function [
    tbl [map!]
    rounds [integer!]
    return: [map!]
] [
    known: to-map collect [
        foreach key keys-of tbl [
            if pair! = type? tbl/:key [
                keep reduce [key tbl/:key]
                remove/key tbl key
            ]
        ]
    ]
    repeat i rounds [
        new-found: to-map collect [
            foreach key keys-of tbl [
                foreach arg tbl/:key [
                    ret: try-solve arg known 
                    if ret [
                        keep reduce [key ret]
                        remove/key tbl key
                        break
                    ]
                ]
            ]
        ]
        if empty? new-found [print i break]
        extend known new-found
    ]
    print i
    return known
]

main: does [
    tbl: to-table read/lines get-input-file

    tbl: add-equalities  tbl

    print known: bottom-up tbl 200
    print length? known
    print select known "X"
    ;print evaluate tbl "SHOVEL"
    ;print evaluate tbl "X"

    ;at-start: mold select tbl "X"

    ;;probe tbl
    ;;print evaluate tbl "SHOVEL"
    ;;print evaluate tbl "X"
    ;known: bottom-up tbl 100
    ;probe known
    ;probe tbl
    ;print any[select tbl "SHOVEL"  select known "SHOVEL"]
    ;print any[select tbl "X"  select known "X"]
    ;print at-start

    ;prin "look for X-coordinates: "
    ;foreach [k v] known [
    ;    if (to-logic all [
    ;        find values-of known v - 1
    ;        find values-of known v + 1
    ;        find values-of known v + -1x1
    ;        find values-of known v + 1x-1
    ;    ]) or (to-logic all [
    ;        find values-of known v - 1x0
    ;        find values-of known v - 0x1
    ;        find values-of known v + 1x0
    ;        find values-of known v + 0x1
    ;    ]) [
    ;        print ["true for " k " at " v]
    ;    ]
    ;]
    ;print " none :("
    
    ;min-x: none foreach v values-of known [ min-x: either min-x [min min-x v/x][v/x] ]
    ;min-y: none foreach v values-of known [ min-y: either min-y [min min-y v/y][v/y] ]
    ;max-x: none foreach v values-of known [ max-x: either max-x [max max-x v/x][v/x] ]
    ;max-y: none foreach v values-of known [ max-y: either max-y [max max-y v/y][v/y] ]
    ;print ["range: " mn: as-pair min-x min-y " to " mx: as-pair max-x max-y " diff " size: mx - mn]
    ;img: make image! reduce [size + 1 black]
    ;foreach v values-of known [
    ;    coord: v - mn + 1
    ;    img/:coord: red
    ;]
    ;save/as %out.png img 'png

]

main
quit
