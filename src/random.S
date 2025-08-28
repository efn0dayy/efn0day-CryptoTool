global generate_key, random_byte

section .text

; ===========================
; generate_key
; Génère une clé pseudo-aléatoire de 16 octets
; Arguments:
;   rdi -> adresse où stocker la clé
; Utilise: rax, rbx, rcx, rdx
; ===========================
generate_key:
    mov rcx, 16          ; nombre d'octets à générer
gen_loop:
    call random_byte      ; génère un octet aléatoire dans al
    mov [rdi], al         ; stocke à l'adresse pointée par rdi
    inc rdi
    loop gen_loop
    ret

; ===========================
; random_byte
; Retourne un octet pseudo-aléatoire dans AL
; Utilise rdtsc et simple mélange
; ===========================
random_byte:
    rdtsc                 ; rdx:rax = timestamp du CPU
    xor rax, rdx          ; mélange rax et rdx
    rol rax, 3            ; rotation bits
    mov al, al            ; ne garder que le low byte
    ret
