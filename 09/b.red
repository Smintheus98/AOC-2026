Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red
#include %ab.red

prepare: function [
    mainboard [block!]
    return: [block!]
] [
    fill mainboard
    mainboard
]

main: does [
    mainboard: prepare read/lines get-input-file
    
    print calc-costs mainboard
]

main
quit
