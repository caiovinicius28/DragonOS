; ==================================
; BOOTLOADER OF SYSTEM
; BY CAIO VINICIUS
; ==================================

; Diretrix 
[BITS 16]
[ORG 7C00h]

; Chamadas de funcoes
call LoadSystem
jmp 0800h:0000h

; Funcao de memoria do sistema
LoadSystem:
    mov ah, 02h
    mov al, 2
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, 80h
    mov bx, 0800h
    mov es, bx
    mov bx, 0000h
    int 13h
ret

; Preenchimento e assinatura MBR
times 510 - ($-$$) db 0
dw 0xAA55
