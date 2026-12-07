Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %ab.red

press-button: function [
    display [integer!]
    button [string!]
    return: [integer!]
] [
    res: case [
        "->" = copy/part skip button 2 2    [ btn-replace display button/2 button/5 ]
        "[oct]" = button                    [ btn-oct display ]
        "[bksp]" = button                   [ btn-bksp display ]
        digit? button/2                     [ btn-digit display button/2 ]
        #"*" = button/2                     [ btn-multiply display button/3 ]
        #"/" = button/2                     [ btn-divide display button/3 ]
    ]
    either 10 ** 4 > res [res] [0]
]

reachable-numbers: function [
    buttons [block!] {block! of string!}
    return: [block!] {block! of integer! displayed numbers}
] [
    all-results: copy [0]
    new-results: copy all-results
    forever [
        new-results: collect [
            foreach dsp new-results [
                foreach btn buttons [
                    val: press-button dsp btn
                    unless find all-results val [
                        keep val
                    ]
                ]
            ]
        ]
        if empty? new-results [break]
        all-results: union all-results new-results
    ]
    return all-results
]


main: does [
    buttons: split trim/lines read get-input-file space
    print sum reachable-numbers buttons 3
]

main
quit
