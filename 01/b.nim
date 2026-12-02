import std / [strutils, sequtils, tables, algorithm]
import parsecli, utils

#type 

proc main =
  let infile = getInputFile()
  let data = infile.readFile.strip.splitLines.mapIt(it.parseInt)
  var tbl = data.toCountTable
  tbl.sort(SortOrder.Ascending)
  let ids = tbl.keys.toSeq
  echo ids[0..2].foldl(a * b, 1)

when isMainModule:
  main()

