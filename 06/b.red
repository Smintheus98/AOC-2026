comment {
idea:
- make first line (border tiles from corner to corner)
    - gives dimension
- make first column
- make last line
- make last column
- from one corner only find new centgrid over neighbour lists of already set elements
    - no fiddling around with the neighbour lists themselfes and their supposedly correct order
- once finished rotate and mirror so that indexes of ids 1, 2 and 3 match
- calculate offset
- find element 2026
}

Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

#include %ab.red


grow-grid: function [
    tbl [map!]
    return: [block!] {block! of block! of elements (string!): 2D grid}
] [

    ; dim (x: row, y: col), assuming grid is a sqare
    dim: to-pair append/dup (copy []) (sqrt length? tbl) 2

    ; create matrix
    grid: collect [
        loop dim/x [
            keep/only append/dup (copy []) none dim/y
        ]
    ]

    ; first line:
    grid/1/1:  node: first find-corners tbl
    step c 2 dim/y [
        grid/1/:c:  node: first sort/compare exclude tbl/:node grid/1 func [a b] [(length? tbl/:a) < (length? tbl/:b)]
    ]

    ; first column
    node: grid/1/1
    step r 2 dim/x [
        r-prev: max 1 r - 2
        grid/:r/1:  node: first sort/compare exclude tbl/:node grid/:r-prev func [a b] [(length? tbl/:a) < (length? tbl/:b)]
    ]

    ; fill by row and column
    step r 2 dim/x [
        step c 2 dim/y [
            r-prev: r - 1
            c-prev: c - 1
            grid/:r/:c: first exclude (intersect (select tbl grid/:r-prev/:c) (select tbl grid/:r/:c-prev))  reduce [grid/:r-prev/:c-prev]
        ]
    ]

    grid
]

transpose: function [
    grid [block!] {modified and returned}
    return: [block!]
] [
    repeat r length? grid [
        step c r + 1 length? grid/1 [
            tmp: grid/:r/:c
            grid/:r/:c: grid/:c/:r
            grid/:c/:r: tmp
        ]
    ]
    grid
]

mirror: function [
    grid [block!] {modified and returned}
    /leftright {default is topdown}
    return: [block!]
] [
    either leftright [
        foreach row grid [
            reverse row
        ]
    ] [
        reverse grid
    ]
    grid
]

find-id: function [
    grid [block!]
    id [string!]
    return: [pair! none!]
] [
    repeat r length? grid [
        if row: find grid/:r id [
            return as-pair r index? row
        ]
    ]
    none
]

coord-of: function [
    grid [block!]
    id [string!]
    orientation-coords [map!]
    return: [pair!]
] [
    op: [ none mirror/leftright transpose mirror mirror/leftright transpose mirror/leftright transpose ]

    forall op [
        ; transform grid
        do reduce [ op/1 grid ]

        offset: none
        all-match: true

        foreach key keys-of orientation-coords [
            pos: find-id grid key
            unless offset [ offset: orientation-coords/:key - pos ]
            if orientation-coords/:key - pos <> offset [
                all-match: false
                break
            ]
        ]

        if all-match [
            return offset + find-id grid id
        ]
    ]
    return none
]

example: context [
    coords: #[ "1" 11x20 "2" 10x22 "3" 12x20 ] searching: "7" ; supposedly 12x22
]
input: context [
    coords: #[ "1" 47x30 "2" 29x59 "3" 56x35 ] searching: "2026" ; 33x41
]

main: does [
    file: get-input-file
    data: instructions2map read/lines file
    tbl: gather data

    grid: grow-grid tbl
    print either file = %example [
        coord-of grid example/searching example/coords
    ] [
        coord-of grid input/searching input/coords
    ]
]

main
quit
