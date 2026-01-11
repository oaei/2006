#!/bin/sh

TESTDIR=`pwd`
JAVALIB=/Java/alignapi/lib
JAVA=/usr/bin/java

COMP='automs coma DSSim falcon hmatch jhuapl OCM prior RiMOM'
FILES=refalign,`echo $COMP | sed "s: :,:g"` 

echo Precision/recall graphs...

cd MERGED

$JAVA -Xmx1200m -cp $JAVALIB/procalign.jar fr.inrialpes.exmo.align.util.GenPlot -l $FILES -t tex -o prgraph.tex

mkdir ../NEWPR
mv *.table ../NEWPR
mv  prgraph.tex ../NEWPR

cd ..
