Red [
    Title:          {Parse CLI}
    Version:        0.0.1
    Author:         {Yannic Kitten}
    File:           %parsecli.red
    Note:           {}
    Description:    {}
]

input-file: %input
example-file: %example
default-file: input-file

usage: {Usage: <exe> --in|-i <inputdatafile>}

get-input-file: function [
    return: [file!]
] [
    file: default-file
    args: system/options/args
    while [not tail? args] [
        switch/default first args [
            "--help" "-h" [
                print usage
                quit
            ]
            "--example" "-e" [
                file: example-file
                args: next args
            ]
            "--in" "-i" [
                if (length? next args) < 1 [
                    cause-error 'user 'message "Missing file name for option '--in'"
                ]
                file: to-file second args
                args: skip args 2
            ]
        ] [
            print usage
            quit/return 1
        ]
    ]

    if not exists? file [
        cause-error 'user 'message rejoin ["File '" to-string file "' does not exist"]
    ]
    return file
]
