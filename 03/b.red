Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

to-tree-list: function [
    field [block!] {block! of equal length string!}
    return: [block!]
] [
    dim: as-pair length? field/1  length? field
    result: collect [
        repeat y dim/y [
            repeat x dim/x [
                if field/:y/:x = #"#" [
                    keep as-pair x y
                ]
            ]
        ]
    ]
]

count-squares: function [
    field [block!] {block! of equal length string!}
    return: [integer!]
] [
    result: 0
    trees: to-tree-list field
    forall trees [
        t1: first trees
        left-trees: next trees
        forall left-trees [
            if tail? left-trees [break]
            t2: first left-trees
            diff: t2 - t1
            ; try right around
            t3: t1 + as-pair negate diff/y diff/x
            t4: t3 + diff
            if (all [ find left-trees t3  find left-trees t4 ]) [
                result: result + 1
            ]
            ; try left around
            t3: t1 + as-pair diff/y negate diff/x
            t4: t3 + diff
            if (all [ find left-trees t3  find left-trees t4 ]) [
                result: result + 1
            ]
        ]
    ]
    result
]

main: does [
    data: read/lines get-input-file

    while [not tail? data] [
        sep: any [find data ""  tail data] ; split at empty line or end of data
        field: copy/part  data  offset? data sep

        print count-squares field

        data: next sep
    ]
]

main
quit
