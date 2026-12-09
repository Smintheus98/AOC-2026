Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %ab.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

instructions2map: function [
    data [block!] {block of string!}
    return: [map!]
] [
    res: copy #[]
    foreach line data [
        parts: split line #"-"
        key: parts/1
        value: split parts/2 #","
        put res key value
    ]
    res
]

gather: function [
    data [map!]
    return: [map!]
] [
    foreach k keys-of data [
        foreach v data/:k [
            put  data  v  union any [data/:v  copy []] reduce [k]
        ]
    ]
    data
]

find-corners: function [
    data [map!]
    return: [block!]
] [
    collect [
        foreach k keys-of data [
            if 2 = length? data/:k [
                keep k
            ]
        ]
    ]
]
