comment {
idea:
- make first line (border tiles from corner to corner)
    - gives dimension
- make first column
- make last line
- make last column
- from one corner only find new centres over neighbour lists of already set elements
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
    return: [block!] {block! of block! of string!: 2D grid of elements}
] [
    res: copy []

    ; first line:
    append res collect [
        keep node: first find-corners tbl
        until [
            keep node: first sort/compare
                exclude tbl/:node to-block node ; issue!
                func [a b] [(length? tbl/:a) < (length? tbl/:b)]
            2 = length? tbl/:node
        ]
    ]

    ; dim (x: row, y: col)
    dim: as-pair  length? tbl / length? res  length? res

    ; create matrix as linear seqence
    append res collect [
        loop dim/x - 1 * dim/y [
            keep none
        ]
    ]

    ; first and last column
    poke res (idx2d 2 1 dim/y)     (lnode: first (exclude (select tbl (first res)) res))
    poke res (idx2d 2 dim/y dim/y) (rnode: first (exclude (select tbl (pick res (idx2d 2 dim/y dim/y))) res))
    step r 3 dim/x [
        lnode: first sort/compare
            exclude tbl/:lnode res
            func [a b] [(length? tbl/:a) < (length? tbl/:b)]
        rnode: first sort/compare
            exclude tbl/:rnode res
            func [a b] [(length? tbl/:a) < (length? tbl/:b)]
        poke res (idx2d r 1 dim/y) lnode
        poke res (idx2d r dim/y dim/y) rnode
    ]

        keep node: first (exclude (select tbl (last res/1))  res/1)
        until [
            keep node: first sort/compare
                exclude tbl/:node to-block node
                func [a b] [(length? tbl/:a) < (length? tbl/:b)]
            2 = length? tbl/:node
        ]
    ]
    res
]

example: context [
    coords: #[ 1 11x20 2 10x22 3 12x20 ] searching: 7 ; supposedly 12x22
]
input: context [
    coords: #[ 1 47x30 2 29x59 3 56x35 ] searching: 2026
]

main: does [
    file: get-input-file
    data: instructions2map read/lines file
    tbl: gather data

    probe grow-grid probe tbl
]

main
quit
