Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %ab.red
    Note:           {The solution for part a and part b is practically identical
                     except for the interpretation of the input data, which is
                     done within the respective main functions.}
]

#include %../lib/utils.red

match-substr: function [
    str [string!]
    substr [string!] {modified!}
    return: [logic!]
] [
    str: copy str
    
    repeat i length? str [
        j: idx-mod i length? substr
        case [
            str/:i = substr/:j  [continue]
            str/:i = #"?"       [continue]
            substr/:j = #"?"    [substr/:j: str/:i continue]
            true                [return false]
        ]
    ]
    return true
]

min-instr: function [
    barcode [string!]
    return: [integer!]
] [
    len: length? barcode
    repeat i len - 1 [
        substr: copy/part barcode i
        if match-substr barcode substr [
            return length? substr
        ]
    ]
    return length? barcode
]

