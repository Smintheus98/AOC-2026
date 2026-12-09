Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

#include %ab.red

example: context [
    coords: #[
        1: 11x20
        2: 10x22
        3: 12x20
    ]
    searching: 7 ; supposedly 12x22
]

input: context [
    coords: #[
        1: 47x30
        2: 29x59
        3: 56x35
    ]
    searching: 2026
]

order-neighbours: function [
    tbl [map!]
    centre [any!]
    return: [block!]
] [
    neigh: copy tbl/:centre
    until [
        n1: first neigh
        n2: second neigh

        while [empty? exclude intersect tbl/:n1 tbl/:n2 to-block centre] [
            append neigh take next neigh
        ]
        neigh: next neigh
        tail? next neigh
    ]
    neigh
]

rotate: function [
    block [block!] {modified}
    /right  {rotate other way around. default is left: remove first element and append it to the back}
    return: [block!]
] [
    return either right [
        insert block take/last block
    ] [
        append block take block
    ]
]

region: function [
    tbl [map!]
    centre [string!]
    return: [block!]
] [
    res: collect [ loop 3 * 3 [ keep copy "" ] ]
    res/2/2: centre
    neigh: order-neighbours tbl centre


]

pick2D: function [
    {grid: rxc -> x=r y=c}
    grid [block!] {block! of block! of element}
    pos [pair!]
    return: [any!]
] [
    x: pos/x y: pos/y
    grid/:x/:y
]

grow-grid: function [
    tbl [map!]
    /rec
        grid [block!] {already partially filled grid}
        pos [pair!]
    return: [block!] {block! of block! of string!: 2D grid of elements}
] [
    either rec [
        elem: pick2D pos
        neigh: tbl/:elem
    ] [
        grid: collect 
        grow-grid/rec tbl grid 1x1
    ]


    res: copy []

    append res collect [
        forever [
            keep node
            next-node: first sort/compare
                exclude tbl/:node to-block last-node
                func [a b] [(length? tbl/:a) < (length? tbl/:b)]
            last-node: node
            node: next-node
        ]
    ]
]

main: does [
    file: get-input-file
    data: instructions2map read/lines file
    tbl: gather data

    print find-centre tbl
]

main
quit
