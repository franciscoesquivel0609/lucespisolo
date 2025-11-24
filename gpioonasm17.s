    .section .data
gpio17_path:
    .string "/home/bh7/lucespisolo/gpio17.txt"

zero:
    .string "0"

    .section .text
    .global _start

_start:
    # ---- Archivo: gpio17 ----
    mov $2, %rax                  # syscall: open
    mov $gpio17_path, %rdi
    mov $0101, %rsi               # O_WRONLY | O_CREAT
    mov $0644, %rdx               # permisos
    syscall

    mov %rax, %rdi                # fd
    mov $1, %rax                  # syscall: write
    mov $zero, %rsi
    mov $1, %rdx                  # tam = 1 byte ("0")
    syscall

    mov $3, %rax                  # syscall: close
    syscall

    # salir del programa
    mov $60, %rax
    xor %rdi, %rdi
    syscall
