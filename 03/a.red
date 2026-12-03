Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

count-squares: function [
    field [block!] {block! of equal length string!}
    return: [integer!]
] [
    result: 0
    repeat r length? field [
        line: field/:r
        len: length? line
        repeat c len [
            if line/:c = #"." [continue]
            repeat dist len - c [
                cc: c + dist
                if line/:cc = #"." [continue]
                rr: r + dist
                if all [rr <= length? field field/:rr/:c = #"#" field/:rr/:cc = #"#"] [
                    result: result + 1
                ]
            ]
        ]
    ]
    return result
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
