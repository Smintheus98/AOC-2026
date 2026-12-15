Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {
        Final try using an equation system
        -> works but takes very long! about 7:30 minutes
        - should be compiled for better performance!
        TODO:
            - maybe accelerate using Red/System?
    }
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

pivot: function [
    sys [map!] {A, x, b}
    d [integer!] {diagonal index}
    return: [logic!]
] [
    if zero? sys/A/:d/:d [
        ; try find row
        repeat i (length? sys/A) - d [ ; step function does not work here properly, as it swallows the return
            k: i + d
            unless zero? sys/A/:k/:d [
                swap-rows sys/A d k
                swap-rows sys/b d k
                return true
            ]
        ]
        ; try find column
        repeat i (length? sys/A/:d) - d [
            k: i + d
            unless zero? sys/A/:d/:k [
                swap-columns sys/A d k
                swap-rows sys/x d k
                return true
            ]
        ]
        ; no pivoting possible!
        return false
    ]
    return true
]

solve: function [
    sys [map!] {Equation system of A, x, b}
    for [string!]
    return: [point2D!]
] [
    ; Gauss
    repeat d max-row: length? sys/A [
        ; swap lines if 0 on diagonal (currently assuming it's possible)
        unless pivot sys d [
            max-row: d - 1
            break
        ]
        ; modify all following rows
        step r d + 1 length? sys/A [
            factor: sys/A/:r/:d / sys/A/:d/:d
            sys/b/:r: sys/b/:r - (sys/b/:d * factor)
            step c d length? sys/A/:r [
                sys/A/:r/:c: sys/A/:r/:c - (sys/A/:d/:c * factor)
            ]
        ]
    ]
    print "Gauss step complete"
    ; Jordan
    step/down d 1 max-row [
        sys/b/:d: sys/b/:d / sys/A/:d/:d
        sys/A/:d/:d: 1.0
        step r 1 d - 1 [
            factor: sys/A/:r/:d / sys/A/:d/:d
            sys/b/:r: sys/b/:r - (sys/b/:d * factor)
            step c d length? sys/A/:r [
                sys/A/:r/:c: sys/A/:r/:c - (sys/A/:d/:c * factor)
            ]
        ]
    ]
    print "Jordan step complete"
    k: index? find sys/x for
    pick sys/b k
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

    sys: build-equation-system relations
    print "system built"
    ;print solve sys "SHOVEL" ; for example2: (10185, 13797), for input: (19959, 11185)
    print solve sys "X" ; for example2: (9970, 13872)
]

main
quit
