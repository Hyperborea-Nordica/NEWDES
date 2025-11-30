@echo off
echo Testing newdes2.exe...
echo Hello, NEWDES2! Test message 123 > test_input.txt

echo Encrypting...
.\newdes2.exe -e -c -k secretpassword < test_input.txt > test_enc_newdes2.bin

echo Decrypting...
.\newdes2.exe -d -c -k secretpassword < test_enc_newdes2.bin > test_output_newdes2.txt

echo Original:
type test_input.txt
echo Decrypted:
type test_output_newdes2.txt

fc /b test_input.txt test_output_newdes2.txt
if errorlevel 1 (
    echo ERROR: Files differ!
) else (
    echo SUCCESS: Files match!
)

