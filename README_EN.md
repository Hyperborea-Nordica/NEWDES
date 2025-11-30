## NEWDES Windows CLI utilities

Two independent ciphers from Bruce Schneier book sources are provided as Windows command-line utilities built with GCC:

- newdes2.exe — Mark Riordan's NEWDES2 (+ optional uuencode/uudecode)
- newde.exe — Richard Outerbridge's NewDE (DES-like variant)

### Build (Windows, GCC/MinGW)

From project root:

```
make
```

This produces `newdes2.exe` and `newde.exe`.

If `make` is unavailable, build manually:

```
gcc -O2 -Wall -x c -o newdes2.exe ND2MAIN.C NEWDES2.C UUCODE.C GETOPT.C -x none
gcc -O2 -Wall -x c -o newde.exe   NEWDEMAIN.C NEWDE.C -x none
```

### newdes2.exe — usage

```
newdes2 {-d|-e} [-c] [-u] -k key <in >out
  -e        encipher (and/or uuencode with -u)
  -d        decipher  (and/or uudecode with -u)
  -c        apply cipher (without -c, acts as copy/uuencode tool)
  -u        uuencode (with -e) / uudecode (with -d)
  -k key    ASCII key (15 bytes are derived by repeating provided text)
```

Notes:
- Block size is 8 bytes; buffer lengths are rounded up to a multiple of 8 during ciphering.
- With `-u`, data is encoded/decoded as traditional uuencode text lines.

#### Examples (cmd.exe)

Encrypt a text file to binary ciphertext and decrypt back:

```
cmd /c "type plain.txt | newdes2.exe -e -c -k secret > enc.bin"
cmd /c "newdes2.exe -d -c -k secret < enc.bin > out.txt"
```

Encrypt and uuencode to printable ASCII, then uudecode+decrypt:

```
cmd /c "type plain.txt | newdes2.exe -e -c -u -k secret > enc.txt"
cmd /c "newdes2.exe -d -c -u -k secret < enc.txt > out.txt"
```

PowerShell equivalents (avoid redirection quirks by running via cmd.exe):

```
powershell -NoProfile -Command "cmd /c 'type plain.txt ^| newdes2.exe -e -c -k secret > enc.bin'"
powershell -NoProfile -Command "cmd /c 'newdes2.exe -d -c -k secret < enc.bin > out.txt'"
```

### newde.exe — usage

```
newde {-d|-e} -k key <in >out
  -e        encrypt
  -d        decrypt
  -k key    ASCII password; an 8-byte key is derived via makekey()
```

Notes:
- This tool pads the last partial 8-byte block with zero bytes on input; output is always a multiple of 8 bytes. Decrypting requires the original length to be known externally if you need to remove padding.
- Uses `makekey()` to hash the ASCII password to an 8-byte key.

#### Examples (cmd.exe)

```
cmd /c "type plain.txt | newde.exe -e -k password > enc.bin"
cmd /c "newde.exe -d -k password < enc.bin > out.bin"
```

### Quick self-test

Create a small file, encrypt and decrypt with each utility, and compare:

```
echo Hello>plain.txt
cmd /c "type plain.txt | newdes2.exe -e -c -k secret > enc2.bin"
cmd /c "newdes2.exe -d -c -k secret < enc2.bin > out2.txt"
fc /b plain.txt out2.txt

cmd /c "type plain.txt | newde.exe -e -k password > enc.bin"
cmd /c "newde.exe -d -k password < enc.bin > out.bin"
fc /b out.bin plain.txt
```

### Files

- ND2MAIN.C — CLI for NEWDES2
- NEWDES2.C — NEWDES2 cipher core
- NEWDES2P.H — NEWDES2 prototypes
- UUCODE.C / UUCODEPR.H — uuencode/uudecode helpers
- GETOPT.C — portable getopt for options parsing
- NEWDE.C / NEWDE.H — NewDE cipher and API
- NEWDEMAIN.C — CLI wrapper for NewDE
- Makefile — builds both executables

### Security notice

These ciphers are historical/educational. Do not use for modern security. Prefer modern, authenticated encryption (e.g., AES-GCM, ChaCha20-Poly1305) with well-reviewed libraries.
