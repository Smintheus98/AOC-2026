Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %ab.red
    Note:           {Used both for part a and part b}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

btn-digit: function [
    display [integer!]
    digit [char!]
    return: [integer!]
] [
    display * 10 + dig2int digit
]

btn-multiply: function [
    display [integer!]
    digit [char!]
    return: [integer!]
] [
    display * dig2int digit
]

btn-divide: function [
    display [integer!]
    digit [char!]
    return: [integer!]
] [
    to-integer display / dig2int digit
]

btn-replace: function [
    display [integer!]
    digit1 [char!]
    digit2 [char!]
    return: [integer!]
] [
    to-integer replace/all form display digit1 digit2
]

btn-oct: function [
    display [integer!]
    return: [integer!]
] [
    res: 0 pos: 0
    while [positive? display] [
        res: res + (display and 7 * (10 ** pos))
        display: display >> 3
        pos: pos + 1
    ]
    res
]

btn-bksp: function [
    display [integer!]
    return: [integer!]
] [
    to-integer display / 10
]
