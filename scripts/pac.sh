#!env bash

file="ef.py"
if [ -n "$1" ]; then
  file=$1
fi

bin=${file%%.*}
src=./scripts/ets/$file

# rm -rf dist
# rm -rf dist*

uv run pyinstaller -F --optimize 2 -s $src
docker start uvt && docker cp $src uvt:/root/ && docker exec uvt uv run pyinstaller -F --optimize 2 -s $file && docker cp uvt:/root/dist/$bin dist

7z a dist-.zip dist
7z l dist-.zip
