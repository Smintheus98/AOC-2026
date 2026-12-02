# AOC-2026
Advent of code 2026

# Resources
- `./lib`:
    - `parsecli.nim` - Types and procedure to handle AOC input files for Nim solutions
    - `utils.nim` - Some small utility procedures for Nim solutions
    - `parsecli.red` - Functions to handle AOC input files for Red solutions
    - `utils.red` - Some small utility functions for Red solutions

- ./config.nims:
```
--path:lib
--define:release
```

- `./touch-solution-nim.sh` - Create Nim template program
- `./touch-solution-red.sh` - Create Red template program

# workflow
- Create directory: `mkdir 01 ; cd 01`
- Copy example data to `example` and Download input file: `wget https://adventofcode.com/2026/day/1/input`
- Create template solution: `../touch-solution-nim.sh a` or `../touch-solution-red.sh a`
- Solve exercise ...
- Validate solution: `nim c -r a -e`, respectively `red a.red -e`
    - possible options are: `--example|-e`, `--in|-i` and `--help|-h`
- Calculate solution: `nim c -r a [-i input]`, respectively `red a.red [-i input]`
    
