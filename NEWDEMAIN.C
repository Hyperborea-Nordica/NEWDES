#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#ifdef MSDOS
#include <io.h>
#endif
#include "newde.h"

static void usage(void) {
	fprintf(stderr,
		"Usage: newde {-d|-e} -k key <in >out\n"
	);
}

int main(int argc, char **argv) {
	int encipher = -1; /* 1 enc, 0 dec */
	char *keystr = NULL;
	unsigned char key[8];
	unsigned char inbuf[8], outbuf[8];
	size_t n;

	for (int i = 1; i < argc; ++i) {
		if (!strcmp(argv[i], "-e")) encipher = 1;
		else if (!strcmp(argv[i], "-d")) encipher = 0;
		else if (!strcmp(argv[i], "-k") && i + 1 < argc) { keystr = argv[++i]; }
		else { usage(); return 1; }
	}
	if (encipher < 0 || !keystr) { usage(); return 1; }

	/* derive 8-byte key from ascii password */
	makekey(keystr, key);
	keyload(key, encipher ? EN0 : DE1);

#ifdef MSDOS
	setmode(fileno(stdin), O_BINARY);
	setmode(fileno(stdout), O_BINARY);
#endif

	while ((n = fread(inbuf, 1, 8, stdin)) > 0) {
		if (n < 8) {
			/* pad with zeros for last block */
			memset(inbuf + n, 0, 8 - n);
		}
		newde(inbuf, outbuf);
		fwrite(outbuf, 1, 8, stdout);
	}
	return 0;
}
