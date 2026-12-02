Red [
    Title:          {Utils}
    Version:        0.0.1
    Author:         {Yannic Kitten}
    File:           %utils.red
    Note:           {}
    Description:    {}
]

product: function [
    values [block! vector! paren! hash!]
    return: [number!]
] [
    result: make any [values/1] 1
    foreach val values [ result: result * val ]
    return result
]

to-count-table: function [
    values [block! vector! string!]
    return: [map!]
] [
    tbl: copy #[]
    foreach val values [ put tbl val  1 + any [tbl/:val 0] ]
    tbl
]

idx-mod: function [a m] [
    ; `//` works like: a + m % m (simplified) so that the result is always forward/wrap-around-positive
    a - 1 // m + 1
]
