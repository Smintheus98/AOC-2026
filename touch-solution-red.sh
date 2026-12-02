#!/usr/bin/env bash

argc=$#
argv=($*)

# print help message
function print_help {
    echo "touch-solution-nim <name, e.g. a, b>"
}

function make_main_body {
    cat << EOF
Red [
    Title:          {Advent of Code solution}
    Author:         {Yannic Kitten}
    File:           %$1
    Note:           {}
]

#include %../lib/parsecli.red
#include %../lib/utils.red

main: does [
    data: load get-input-file

]

main
quit
EOF
}

for i in `seq 0 $((argc - 1))` ; do
    arg=${argv[$i]}
    case $arg in
        "-h" | "--help")
            print_help
            exit 0
            ;;
        -*)
            echo "Error: invalid option $arg!"
            print_help
            exit 1
            ;;
        "")
            echo "Error: missing argument!"
            print_help
            exit 1
            ;;
        *)
            file=$arg.red
            make_main_body $file >> $file
            ;;
    esac
done

if [[ $argc -eq 0 ]] ; then
    echo "Error: missing argument!"
    print_help
    exit 1
fi
