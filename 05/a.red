Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %ab.red

press-button: function [
    display [integer!]
    button [string!]
    return: [integer!]
] [
    case [
        "->" = copy/part skip button 2 2    [ btn-replace display button/2 button/5 ]
        "[oct]" = button                    [ btn-oct display ]
        "[bksp]" = button                   [ btn-bksp display ]
        digit? button/2                     [ btn-digit display button/2 ]
        #"*" = button/2                     [ btn-multiply display button/3 ]
        #"/" = button/2                     [ btn-divide display button/3 ]
    ]
]

reachable-numbers: function [
    buttons [block!] {block! of string!}
    iterations [integer!]
    return: [block!] {block! of integer! displayed numbers}
] [
    results: copy [0]
    loop iterations [
        results: union results collect [
            foreach dsp results [
                foreach btn buttons [
                    keep press-button dsp btn
                ]
            ]
        ]
    ]
    return results
]


main: does [
    buttons: split trim/lines read get-input-file space
    print sum probe sort reachable-numbers buttons 3
]

main
quit
