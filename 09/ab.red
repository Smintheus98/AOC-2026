Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %ab.red
    Note:           {}
]


stringify: function [
    mainboard [block!]
    return: [string!]
] [
    rejoin collect [
        keep "["
        keep newline
        repeat r length? mainboard [
            keep "  >"
            keep replace/all (copy mainboard/:r) dot space
            keep "<"
            keep newline
        ]
        keep "]"
        keep newline
    ]
]

printing-costs: #[
    #"."  0
    #"#"  0
    #"|"  2
    #"-"  3
    #"F"  5
    #"7"  7
    #"L"  11
    #"J"  13
]

calc-costs: function [
    mainboard [block!] {block! of string!}
    return: [integer!]
] [
    res: sum collect [
        repeat r length? mainboard [
            repeat c length? mainboard/:r [
                keep 1 + (r - 1) + (c - 1 * 1000) * select printing-costs mainboard/:r/:c
            ]
        ]
    ]
]

true?:        func [a] [a = true]
false?:       func [a] [a = false]
maybe?:       func [a] [a = 'maybe]

try-fill-tile: function [
    mainboard [block!] {block! of string!; manipulated}
    r [integer!] c [integer!]
    return: [logic!] {Anything changed?}
] [
    m: mainboard
    n: length? mainboard
    r-: r - 1 r+: r + 1
    c-: c - 1 c+: c + 1

    above: case [
        any [r = 1  one-of "#-LJ" m/:r-/:c] [false]
        dot = m/:r-/:c ['maybe]
        true [true]
    ]
    right: case [
        any [c = n  one-of "#|FL" m/:r/:c+] [false]
        dot = m/:r/:c+ ['maybe]
        true [true]
    ]
    below: case [
        any [r = n  one-of "#-F7" m/:r+/:c] [false]
        dot = m/:r+/:c ['maybe]
        true [true]
    ]
    left: case [
        any [c = 1  one-of "#|J7" m/:r/:c-] [false]
        dot = m/:r/:c- ['maybe]
        true [true]
    ]
    
    return case [
        any [ all [true? above  true? right]  all [false? below  false? left ] ]  [m/:r/:c: #"L"  true]
        any [ all [true? right  true? below]  all [false? left   false? above] ]  [m/:r/:c: #"F"  true]
        any [ all [true? below  true? left ]  all [false? above  false? right] ]  [m/:r/:c: #"7"  true]
        any [ all [true? left   true? above]  all [false? right  false? below] ]  [m/:r/:c: #"J"  true]
        any [ all [true? above  true? below]  all [false? left   false? right] ]  [m/:r/:c: #"|"  true]
        any [ all [true? left   true? right]  all [false? above  false? below] ]  [m/:r/:c: #"-"  true]
        true                                                                      [false]
    ]
]

try-fill: function [
    mainboard [block!] {block! of string!; manipulated}
    return: [logic!] {Anything changed?}
] [
    changed?: no
    repeat r length? mainboard [
        repeat c length? mainboard/:r [
            unless mainboard/:r/:c = #"." [ continue ]
            if try-fill-tile mainboard r c [
                changed?: yes
            ]
        ]
    ]
    return changed?
]

fill: function [
    mainboard [block!] {block! of string!; manipulated}
    /output file [file!]
] [
    if output [ delete file ]
    until [
        if output [ write/append/lines file stringify mainboard ]
        not try-fill mainboard
    ]
]

