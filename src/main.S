global _start
extern generate_key, encrypt, decrypt, print_string, read_input

section .data
menu db "efn0day CryptoTool>",0
input db 64

section .bss
key resb 16

section .text
_start:
main_loop:
    mov rsi, menu
    call print_string
    call read_input

    ; Demo : XOR encrypt/decrypt
    mov rsi, input
    mov rdi, key
    call encrypt
    call print_string

    jmp main_loop
