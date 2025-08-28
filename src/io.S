global print_string, read_input

print_string:
    mov rax, 1      ; sys_write
    mov rdi, 1      ; stdout
    mov rdx, 64
    syscall
    ret

read_input:
    mov rax, 0      ; sys_read
    mov rdi, 0      ; stdin
    mov rdx, 64
    syscall
    ret
