Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

#include %ab.red

find-centre: function [
    tbl [map!]
    return: [string!]
] [
    corners: find-corners tbl
    diag: collect [
        keep node: first corners
        helper: tbl/:node
        until [
            keep node: first exclude intersect (select tbl first helper) (select tbl second helper)  to-block node
            empty? helper: exclude tbl/:node helper
        ]
    ]
    pick diag to-integer (length? diag) / 2 + 1
]

main: does [
    data: instructions2map read/lines get-input-file
    tbl: gather data

    print find-centre tbl
]

main
quit
