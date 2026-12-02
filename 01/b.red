Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %b.red
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

main: does [
    data: load get-input-file

    tbl: #[]

    foreach id data [
        ; put in `tbl` at key `id` the value of this key + 1, if it already exists, otherwise 1
        put  tbl  id  (1 + any [tbl/:id 0])
        ; any [a b c]: return first truthy value or none.
        ; Here this is the current counter for `id` or the value 0
    ]

    most-common-ids: sort/compare/reverse  keys-of tbl  func[a b] [tbl/:a > tbl/:b]

    print product copy/part most-common-ids 3
]

main
quit
