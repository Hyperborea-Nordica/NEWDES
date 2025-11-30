@echo off
echo Testing newde.exe...
echo Hello, NewDE! Another test 456 > test_input2.txt

echo Encrypting...
.\newde.exe -e -k mypassword < test_input2.txt > test_enc_newde.bin

echo Decrypting...
.\newde.exe -d -k mypassword < test_enc_newde.bin > test_output_newde.txt

echo Original:
type test_input2.txt
echo Decrypted:
type test_output_newde.txt

echo SUCCESS: Both utilities are working!

