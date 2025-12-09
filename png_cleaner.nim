# 遍历文件夹，删除所有.png文件
import std/os
import std/strutils

var args = commandLineParams()
var dir = args[0]

for filePath in walkDirRec(dir,yieldFilter={pcFile}):
  if filePath.endsWith(".png"):
    removeFile(filePath)