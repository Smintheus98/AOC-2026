Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red

#include %ab.red

main: does [
    barcode: trim/with read get-input-file newline 

    print min-instr barcode
]

main
quit
