Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

get-password: function [
    seed [string!]
    start [integer!]
    len [integer!]
    return: [string!]
] [
    text: copy seed
    N: 1
    while [(length? text) < (start + len)] [
        append text reverse copy/part at text N N
        N: N + 1
    ]
    return copy/part at text start len
]

main: does [
    data: load get-input-file
    print get-password form data/seed data/start data/length
]

main
quit
