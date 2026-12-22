Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %a.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red
#include %ab.red


main: does [
    mainboard: read/lines get-input-file

    fill/output mainboard %out.txt

    print calc-costs mainboard
]

main
quit
