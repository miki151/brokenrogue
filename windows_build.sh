#!/bin/sh
DIR="brokenrogue-$1"
mkdir $DIR
zenon --optimize=3 -o $DIR/brokenrogue.exe --cpp="~/Downloads/mxe/usr/bin/i686-w64-mingw32.shared.dw2-g++ -O3 -Isrc/ -I/home/michal/Downloads/mxe/usr/x86_64-w64-mingw32.shared/include/SDL2 -mwindows" --cpp_libs mingw32 --cpp_libs SDL2main --cpp_libs SDL2 --cpp_libs SDL2_ttf
strip $DIR/brokenrogue.exe
cp dll/*.dll $DIR
cp *.txt $DIR
cp *.ttf $DIR
cp icon.png $DIR
cp -R sprites $DIR
zip -r ../$DIR.zip $DIR
rm -Rf $DIR
