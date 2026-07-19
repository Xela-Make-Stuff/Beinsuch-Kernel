; ============================================
; SBoot v0.1.0
; Beinsuch Bootloader
; Written in NASM
; ============================================

[org 0x7C00]
bits 16

start:

    cli

    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    sti

    mov si, title

.print:

    lodsb

    cmp al, 0
    je done

    mov ah, 0x0E
    mov bh, 0
    mov bl, 0x07

    int 0x10

    jmp .print

done:

    cli

halt:

    hlt
    jmp halt

title db 13,10
      db "SBoot v0.1.0",13,10
      db "Booting Beinsuch Kernel...",13,10
      db 0

times 510-($-$$) db 0
dw 0xAA55
