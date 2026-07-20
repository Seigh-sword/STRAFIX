; STRAFIX - Terminal Game for Linux x86_64
; NASM Assembly - Super dangerous if you lose
; Build: nasm -f elf64 src/game.asm -o src/game.o && ld src/game.o -o strafix
; Run:   ./strafix

global _start

section .data
    welcome_msg db "THIS IS STRAFIX", 0x0A, 0x00
    welcome_len equ $ - welcome_msg
    
    prompt_msg db "> ", 0x00
    prompt_len equ $ - prompt_msg
    
    die_msg db "YOU DIED. STRAFIX ACTIVATED.", 0x0A, 0x00
    die_len equ $ - die_msg
    
    safe_msg db "STRAFIX HAS BEEN DISABLED. YOU SURVIVED.", 0x0A, 0x00
    safe_len equ $ - safe_msg
    
    win_msg db "YOU BEAT STRAFIX! IMPOSSIBLE!", 0x0A, 0x00
    win_len equ $ - win_msg
    
    buf times 256 db 0

section .bss
    lives resb 1
    secret_buffer resb 64

section .text

_start:
    mov byte [lives], 3
    call print_welcome
    
game_loop:
    ; Get CPU timestamp for pseudo-random seed
    rdtsc
    mov rbx, rax
    
    ; Generate secret phrase from seed
    call compute_secret
    
    ; Print prompt
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, prompt_msg
    mov rdx, prompt_len
    syscall
    
    ; Read input
    mov rax, 0          ; sys_read
    mov rdi, 0          ; stdin
    mov rsi, buf
    mov rdx, 256
    syscall
    
    ; Remove newline from input
    mov rcx, rax
    cmp byte [rsi+rcx-2], 0x0A
    jne .no_newline
    mov byte [rsi+rcx-2], 0
.no_newline:
    
    ; Compare user input with computed secret
    mov rsi, buf
    mov rdi, secret_buffer
    call strcmp
    test rax, rax
    jne .wrong_answer
    
    ; WIN!
    call print_win
    jmp _exit_safe
    
.wrong_answer:
    ; Decrement lives
    dec byte [lives]
    jnz game_loop
    
    ; Out of lives - STRAFIX (DANGEROUS FEATURE DISABLED)
    call print_die
    call lose_game
    
_exit_safe:
    mov rax, 60         ; sys_exit
    xor rdi, rdi
    syscall

print_welcome:
    mov rax, 1
    mov rdi, 1
    mov rsi, welcome_msg
    mov rdx, welcome_len
    syscall
    ret

print_die:
    mov rax, 1
    mov rdi, 1
    mov rsi, die_msg
    mov rdx, die_len
    syscall
    ret

print_win:
    mov rax, 1
    mov rdi, 1
    mov rsi, win_msg
    mov rdx, win_len
    syscall
    ret

; Compute secret phrase at runtime
; Uses rdtsc value and CPU state as entropy
; The result is never stored in memory permanently
compute_secret:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    
    ; rbx contains rdtsc value from caller
    
    ; Get CPU brand string via CPUID
    mov rax, 0x40000000
    cpuid
    
    ; Mix rdtsc with CPUID results
    mov r12, rbx        ; rdtsc
    xor r12, rax        ; mix with cpuid eax
    xor r12, rbx        ; mix with cpuid ebx
    xor r12, rcx        ; mix with cpuid ecx
    xor r12, rdx        ; mix with cpuid edx
    
    ; Generate 32-character secret
    mov rcx, 32
    mov rsi, secret_buffer
    
.gen_loop:
    ; Rotate and mix to get next character
    rol r12, 3
    xor r12, 0x5A5A5A5A5A5A5A5A
    
    ; Get character (printable ASCII 33-126)
    mov rdx, r12
    and rdx, 0x7F
    cmp rdx, 32
    jle .gen_loop
    cmp rdx, 126
    jge .gen_loop
    
    mov [rsi], dl
    inc rsi
    loop .gen_loop
    
    mov byte [rsi], 0   ; null terminate
    
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

; Simple strcmp: compares rsi and rdi, returns 0 if equal
strcmp:
    push rbx
.loop:
    mov al, [rsi]
    mov bl, [rdi]
    cmp al, bl
    jne .diff
    test al, al
    je .same
    inc rsi
    inc rdi
    jmp .loop
.same:
    xor eax, eax
    pop rbx
    ret
.diff:
    mov eax, 1
    pop rbx
    ret

; lose_game - DANGEROUS FEATURE DISABLED
; Original behavior: execute lose.sh (rm -rf *)
; Current behavior: does nothing
; The dangerous code is intentionally removed for safety
lose_game:
    ret
