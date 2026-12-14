Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {Final try using an equation system}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

character: charset [#"A" - #"Z"]
ident: [some character]
digit: charset [#"0" - #"9"]
number: [[ "+" | "-" | "" ] some digit]
coordinate: [number "," number]

coord-to-point: function [
    coord [string!]
    return: [point2D!]
] [
    parts: split coord #","
    as-point2D  to-integer parts/1  to-integer parts/2
]

build-equation-system: function [
    relations [block!] {block! of lines (string!)}
    return: [map!] {map! of A, x and b, where:
        - A is a matrix (block! of block!)
        - x is a list of variables (block!)
        - b is a list of rhs scalar values (block!)
    }
] [
    ; obtain infos on the system, by parsing the given relations
    vars: copy []
    eq: copy []
    foreach line relations [
        parse line rule: [
            copy name some ident ; copy identifier at the front into variable `name`
            " is " ; next word always is "is"
            [ "at " copy coord coordinate ; match "at 123,456"
                (append/only eq compose/deep [A: [ 1 ] x: [(name)] b: (coord-to-point coord)])
                (append vars name)
            | copy coord coordinate " from " copy a ident ; match "-123,+456 from A"
                (append/only eq compose/deep [A: [ 1 -1 ] x: [(name) (a)] b: (coord-to-point coord)])
                (append vars reduce [name a])
            | "between " copy a ident " and " copy b ident ; match "between A and B"
                (append/only eq compose/deep [A: [ 1 -0.5 -0.5 ] x: [(name) (a) (b)] b: (0, 0)])
                (append vars reduce [name a b])
            ]
        ]
    ]

    ; build system: A * vars = b
    vars: unique vars
    A: copy []
    b: copy []

    repeat i length? eq [
        append b eq/:i/b
        append/only A  (append/dup (copy []) 0.0 (length? vars))
        repeat k length? eq/:i/x [
            j: index? find vars eq/:i/x/:k
            A/:i/:j: to-float eq/:i/A/:k
        ]
    ]
    return to-map reduce ['A A 'x vars 'b b]
]

swap-rows: function [
    v [block!]
    i [integer!]
    j [integer!]
] [
    tmp: v/:i
    v/:i: v/:j
    v/:j: tmp
]

swap-columns: function [
    v [block!]
    i [integer!]
    j [integer!]
] [
    forall v [
        tmp: v/1/:i
        v/1/:i: v/1/:j
        v/1/:j: tmp
    ]
]

solve: function [
    sys [map!] {Equation system of A, x, b}
    for [string!]
    return: [point2D!]
] [
    A: sys/A
    b: sys/b
    ; Gauss
    repeat r max-row: length? A [
        ; swap lines if 0 on diagonal (currently assuming it's possible)
        if zero? A/:r/:r [
            ; swap rows
            k: step rr r + 1 length? A [
                unless zero? A/:rr/:r [
                    break/return rr
                ]
            ]
            either none? k [
                max-row: r
                break
            ] [
                swap-rows A r k
                swap-rows b r k
            ]
        ]
        ; modify all following rows
        step rr r + 1 length? A [
            factor: A/:rr/:r / A/:r/:r
            step c r length? sys/x [
                A/:rr/:c: A/:rr/:c - (A/:r/:c * factor)
            ]
            b/:rr: b/:rr - (b/:r * factor)
        ]
    ]
    ; Jordan
    ;step/down r 1 max-row [
    ;    b/:r: b/:r / A/:r/:r
    ;    A/:r/:r: 1.0
    ;    step rr 1 r - 1 [
    ;        factor: A/:rr/:r / A/:r/:r
    ;        step c r length? sys/x [
    ;            A/:rr/:c: A/:rr/:c - (A/:r/:c * factor)
    ;        ]
    ;        b/:rr: b/:rr - (b/:r * factor)
    ;    ]
    ;]
    print-matrix A
    probe b
    k: index? find sys/x for
    pick b k
]

print-matrix: function [
    A [block!]
] [
    print rejoin collect [
        keep reduce ["[" newline]
        repeat i n: length? A [
            keep "  [ "
            repeat j m: length? A/:i [
                keep reduce [ pad/left A/:i/:j 6 " "]
            ]
            keep reduce ["]" newline]
        ]
        keep "]"
    ]
]

main: does [
    relations: read/lines get-input-file

    probe sys: build-equation-system relations
    print solve sys "SHOVEL" ; for example2: (10185, 13797), for input: (19959, 11185)
    ;print solve sys "X" ; for example2: (9970, 13872)
]

main
quit
