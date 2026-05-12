ECHO OFF
cls
echo "Montando o bootloader do DragonOS"
nasm -f bin bootloader.asm -o bin/bootloader.bin
echo "Montando o kernel do DragonOS"
nasm -f bin kernel.asm -o bin/kernel.bin
echo "Montando o sistema de janelas do DragonOS"
nasm -f bin window.asm -o bin/window.bin
pause
