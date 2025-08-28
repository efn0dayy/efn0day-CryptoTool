global encrypt, decrypt, generate_key

encrypt:
    mov rcx, 16
xor_loop:
    mov al, [rsi]
    xor al, [rdi]
    mov [rsi], al
    inc rsi
    inc rdi
    loop xor_loop
    ret

decrypt:
    jmp encrypt

generate_key:
    ; key pseudo-aléatoire simple
    mov rcx, 16
gen_loop:
    rdtsc
    xor rax, rdx
    mov [rdi], al
    inc rdi
    loop gen_loop
    ret
