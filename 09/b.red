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

sequences!: context [
    seqs: make block! []
    conns: make map! []
]

dir-pos: function [
    pos [pair!]
    dir [word!]
    return: [pair!]
] [
    return switch dir [
        above [pos + -1x0]
        right [pos + 0x1]
        below [pos + 1x0]
        left  [pos + 0x-1]
    ]
]

find-end: function [
    {Given any position within one path this function finds one of the ends.}
    mainboard [block!]
    pos [pair!]
    return: [pair!]
] [
    ch: pick2 mainboard pos
    dir-from: switch ch [
        #"L" ['above]
        #"F" ['right]
        #"7" ['below]
        #"J" ['left]
        #"|" ['above]
        #"-" ['left]
    ]
    forever [
        dir-to: switch ch [
            #"L" [either dir-from = 'above ['right]['above]]
            #"F" [either dir-from = 'right ['below]['right]]
            #"7" [either dir-from = 'below ['left ]['below]]
            #"J" [either dir-from = 'left  ['above]['left ]]
            #"|" [either dir-from = 'above ['below]['above]]
            #"-" [either dir-from = 'left  ['right]['left ]]
        ]
        next-pos: dir-pos pos dir-to
        ch: pick2 mainboard next-pos

        if ch = dot [return pos]

        pos: next-pos
        dir-from: switch dir-to [
            above ['below]
            right ['left ]
            below ['above]
            left  ['right]
        ]
    ]
]

walk: function [
    mainboard [block!]
    start [pair!]
    return: [block!]
] [
    return collect [
        ch: pick2 mainboard pos
        dir-from: case ch [
            all [ch = #"L"  dot = pick2 mainboard dir-pos pos 'above] ['above]
            all [ch = #"L"  dot = pick2 mainboard dir-pos pos 'right] ['right]
            all [ch = #"F"  dot = pick2 mainboard dir-pos pos 'right] ['right]
            all [ch = #"F"  dot = pick2 mainboard dir-pos pos 'below] ['below]
            all [ch = #"7"  dot = pick2 mainboard dir-pos pos 'below] ['below]
            all [ch = #"7"  dot = pick2 mainboard dir-pos pos 'left ] ['left ]
            all [ch = #"J"  dot = pick2 mainboard dir-pos pos 'left ] ['left ]
            all [ch = #"J"  dot = pick2 mainboard dir-pos pos 'above] ['above]
            all [ch = #"|"  dot = pick2 mainboard dir-pos pos 'above] ['above]
            all [ch = #"|"  dot = pick2 mainboard dir-pos pos 'below] ['below]
            all [ch = #"-"  dot = pick2 mainboard dir-pos pos 'left ] ['left ]
            all [ch = #"-"  dot = pick2 mainboard dir-pos pos 'right] ['right]
        ]
        keep pos
        forever [
            dir-to: switch ch [
                #"L" [either dir-from = 'above ['right]['above]]
                #"F" [either dir-from = 'right ['below]['right]]
                #"7" [either dir-from = 'below ['left ]['below]]
                #"J" [either dir-from = 'left  ['above]['left ]]
                #"|" [either dir-from = 'above ['below]['above]]
                #"-" [either dir-from = 'left  ['right]['left ]]
            ]
            next-pos: dir-pos pos dir-to
            ch: pick pick mainboard next-pos/x next-pos/y

            if ch = dot [break]

            keep pos: next-pos
            dir-from: switch dir-to [
                above ['below]
                right ['left ]
                below ['above]
                left  ['right]
            ]
        ]
    ]
]

find-connectors: function [
    {Find all dangling connectors over a pot-hole}
    mainboard [block!]
    pos [pair!]
    return: [block!]
] [
    ch: pick-pair mainboard pos
    ; TBD
]

sequentialize: function [
    mainboard [block!]
    return: [object!] {squences!}
] [
    
]

main: does [
    mainboard: prepare read/lines get-input-file
    
    print calc-costs mainboard
]

main
quit
