Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red

#include %ab.red

main: does [
    data: read/lines get-input-file
    
    print sum collect [
        foreach barcode data [
            keep min-instr barcode
        ]
    ]
]

main
quit
