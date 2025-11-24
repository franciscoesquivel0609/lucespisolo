    .section .data
gpio17_path:
    .string "/home/bh7/lucespisolo/gpio17.txt"
gpio27_path:
    .string "/home/bh7/lucespisolo/gpio27.txt"
gpio22_path:
    .string "/home/bh7/lucespisolo/gpio22.txt"

zero:
    .string "1"

    .section .text
    .global _start

_start:
    # ---- Archivo 1: gpio17 ----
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

    mov %rdi, %rdi                # fd
    mov $3, %rax                  # syscall: close
    syscall

    # ---- Archivo 2: gpio27 ----
    mov $2, %rax
    mov $gpio27_path, %rdi
    mov $0101, %rsi
    mov $0644, %rdx
    syscall

    mov %rax, %rdi
    mov $1, %rax
    mov $zero, %rsi
    mov $1, %rdx
    syscall

    mov $3, %rax
    syscall

    # ---- Archivo 3: gpio22 ----
    mov $2, %rax
    mov $gpio22_path, %rdi
    mov $0101, %rsi
    mov $0644, %rdx
    syscall

    mov %rax, %rdi
    mov $1, %rax
    mov $zero, %rsi
    mov $1, %rdx
    syscall

    mov $3, %rax
    syscall

    # salir del programa
    mov $60, %rax
    xor %rdi, %rdi
    syscall
