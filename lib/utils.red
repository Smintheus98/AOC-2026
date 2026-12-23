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

step: function [
  {Evaluates body for each value between low and high inclusively}
  'word   [word!]     {Iteration counter; not local to loop}
  low     [integer!]  {Lower bound of iteration series} 
  high    [integer!]  {Upper bound of iteration series}
  body    [block!]    {Block to execute}
  /down               {Iterate backwards, from high to low}
] [
  repeat _ high - (low - 1) [
    set word either down [high + 1 - _][low - 1 + _]
    do body
  ]
]

digit?: function [
    ch [char!]
    return: [logic!]
] [
    all [ ch >= #"0"  ch <= #"9" ]
]

dig2int: function [
    digit [char!]
    return: [integer!]
] [
    either digit? digit [
        to-integer digit - #"0"
    ] [
        0
    ]
]

idx2d: function [
    x [integer!] {`r`}
    y [integer!] {`c`}
    ny [integer!] {`nc`}
    return: [integer!]
] [
    (x - 1) * ny + y
]

one-of: function [
    series [block! string!]
    element [scalar!]
    return: [logic!]
] [
    return to-logic find series element
]

pick2: function [
    field [block!]
    pos [pair!]
] [
    pick pick field pos/x pos/y
]

