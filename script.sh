#!/bin/bash

yacc -d -y --debug --verbose 24201436_24141098.y
echo 'Generated the parser C file as well the header file'
g++ -w -c -o y.o y.tab.c
echo 'Generated the parser object file'
flex 24201436_24141098.l
echo 'Generated the scanner C file'
g++ -fpermissive -w -c -o l.o lex.yy.c
# if the above command doesn't work try g++ -fpermissive -w -c -o l.o lex.yy.c
echo 'Generated the scanner object file'
g++ y.o l.o -o parser
echo 'All ready, running'

# Run the parser
./parser input2.txt
echo 'Output written to 24201436_24141098_log.txt'