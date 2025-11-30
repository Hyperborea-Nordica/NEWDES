CC=gcc
CFLAGS=-O2 -Wall

all: newdes2.exe newde.exe

newdes2.exe: ND2MAIN.C NEWDES2.C UUCODE.C GETOPT.C NEWDES2P.H UUCODEPR.H
	$(CC) $(CFLAGS) -x c -o $@ ND2MAIN.C NEWDES2.C UUCODE.C GETOPT.C -x none

newde.exe: NEWDEMAIN.C NEWDE.C NEWDE.H
	$(CC) $(CFLAGS) -x c -o $@ NEWDEMAIN.C NEWDE.C -x none

clean:
	rm -f newdes2.exe newde.exe *.o


