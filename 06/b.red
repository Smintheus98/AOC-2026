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
    return: [block!] {block! of string!: flattened 2D grid of elements}
] [

    ; dim (x: row, y: col), assuming grid is a sqare
    dim: to-pair append/dup (copy []) (sqrt length? tbl) 2

    ; create matrix as linear seqence
    grid: append/dup (copy []) none dim/x * dim/y

    ; first line:
    poke grid 1  (node: first find-corners tbl)
    step c 2 dim/y [
        poke grid c  (node: first sort/compare exclude tbl/:node grid func [a b] [(length? tbl/:a) < (length? tbl/:b)])
    ]

    ; first column
    ;poke grid (idx2d 2 1 dim/y)  (node: first (exclude (select tbl (first grid)) grid))
    node: grid/1
    step r 2 dim/x [
        poke grid (idx2d r 1 dim/y)  (node: first sort/compare exclude tbl/:node grid func [a b] [(length? tbl/:a) < (length? tbl/:b)])
    ]

    ; fill by row and column
    step r 2 dim/x [
        step c 2 dim/y [
            idx:       idx2d r     c     dim/y
            idx-above: idx2d r - 1 c     dim/y
            idx-left:  idx2d r     c - 1 dim/y
            node: first exclude (intersect (select tbl grid/:idx-above) (select tbl (grid/:idx-left))) grid
            poke grid idx node
        ]
    ]

    grid
]

transpose-grid: function [
    grid [block!]
    return: [block!]
] [
    
]
 
draw-grid: function [
    grid [block!] {block! of block! of elements}
    dim [pair!] {x: row, y: col}
    return: [string!]
] [
    result: copy ""
    line-sep: append/dup copy "" "  |     " dim/y
    repeat r dim/x [
        repeat c dim/y [
            append result pad/left pick grid (idx2d r c dim/y) 4
            unless c = dim/y [ append result " -- " ]
        ]
        unless r = dim/x [ append result reduce [newline line-sep newline] ]
    ]
    result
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

    grid: grow-grid probe tbl
    dim: as-pair sqrt length? grid sqrt length? grid
    write %out.grid draw-grid grid dim
]

main
quit
