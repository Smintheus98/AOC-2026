Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

calc-n-iter: function [
    l0 [number!] {len of seed}
    l-star [number!] {mininal length}
    return: [number!] {n}
] [
    comment {
        l0 = length of the seed
        ln = l0 + sum{i=1,...,n}(i) = 1/2 n ^ 2 + 1/2 n + l0
        <=>
        n ^ 2 + n - 2(l* - l0) = 0
        <=>
        n = - 1/2 + sqrt(1/4 + 2 (l* - l0))
    }
    q: l-star - l0 * 2

    (sqrt q + 0.25) - 0.5
]

look-back: function [
    seed [string!]
    idx [number!]
    return: [char!]
] [
    l0: length? seed
    return either idx <= l0 [
        pick seed to-integer idx
    ] [
        n: round/ceiling calc-n-iter l0 idx ; idx lies within block n
        idx-block-n: n - 1 * n / 2 + l0 + 1 ; start index of block n
        offset: idx - idx-block-n + 1       ; offset of idx within block n
        new-idx: n + (n - offset)           ; block n has been copied from index n for n values, but reversed! so offset applies backwards from block size n
        look-back seed new-idx              ; recursive call
    ]
]

get-password: function [
    seed [string!]
    start [number!]
    len [integer!]
    return: [string!]
] [
    return rejoin collect [
        repeat i len [
            keep look-back seed start + (i - 1)
        ]
    ]
]

main: does [
    data: load get-input-file
    offset: 100000000000000
    print get-password form data/seed data/start + offset data/length
]

main
quit
