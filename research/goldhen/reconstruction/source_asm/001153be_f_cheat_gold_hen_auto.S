/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1153be, "ax"
    .globl f_cheat_gold_hen_auto
f_cheat_gold_hen_auto:
    .globl a_1153be
a_1153be:
    push r15
a_1153c0:
    push r14
a_1153c2:
    push r13
a_1153c4:
    push r12
a_1153c6:
    push rbp
a_1153c7:
    push rbx
a_1153c8:
    sub rsp, 0x118
a_1153cf:
    mov rbx, rdi
a_1153d2:
    lea r12, [rsp + 0x10]
a_1153d7:
    lea r14, [rip + d_185013]
a_1153de:
    mov rdi, r12
a_1153e1:
    call a_114866
a_1153e6:
    call a_117b89
a_1153eb:
    mov rsi, r12
a_1153ee:
    mov rdi, rax
a_1153f1:
    mov rbp, rax
a_1153f4:
    call a_117c39
a_1153f9:
    mov rdi, rbx
a_1153fc:
    call a_115388
a_115401:
    mov rdx, r14
a_115404:
    lea rsi, [rip + d_18501d]
a_11540b:
    mov rdi, rbp
a_11540e:
    call a_11810b
a_115413:
    test rax, rax
a_115416:
    .byte 0x74
    .byte (a_115429 - . - 1) & 0xff
a_115418:
    mov rsi, rax
a_11541b:
    mov edx, 0xff
a_115420:
    mov rdi, rbx
a_115423:
    call qword ptr [rip + d_18a618]
a_115429:
    xor r13d, r13d
a_11542c:
    lea r15, [rip + d_187cc8]
a_115433:
    mov rax, qword ptr [rbp]
a_115437:
    cmp dword ptr [rax + 0x10], r13d
a_11543b:
    .byte 0x0f, 0x8e
    .long a_1154c6 - . - 4
a_115441:
    mov r12, r13
a_115444:
    mov rsi, r14
a_115447:
    shl r12, 4
a_11544b:
    add r12, qword ptr [rax + 8]
a_11544f:
    mov rdi, qword ptr [r12]
a_115453:
    call qword ptr [rip + d_18a638]
a_115459:
    test eax, eax
a_11545b:
    .byte 0x74
    .byte (a_1154be - . - 1) & 0xff
a_11545d:
    mov rdi, qword ptr [r12 + 8]
a_115462:
    mov rsi, r15
a_115465:
    call qword ptr [rip + d_18a638]
a_11546b:
    test eax, eax
a_11546d:
    .byte 0x75
    .byte (a_1154be - . - 1) & 0xff
a_11546f:
    mov al, byte ptr [rbx + 0x110]
a_115475:
    mov rdi, qword ptr [rbx + 0x108]
a_11547c:
    lea esi, [rax + 1]
a_11547f:
    mov byte ptr [rbx + 0x110], sil
a_115486:
    movzx esi, sil
a_11548a:
    shl rsi, 3
a_11548e:
    call qword ptr [rip + d_18a680]
a_115494:
    movzx edx, byte ptr [rbx + 0x110]
a_11549b:
    mov qword ptr [rbx + 0x108], rax
a_1154a2:
    mov rdi, qword ptr [r12]
a_1154a6:
    lea rdx, [rax + rdx*8 - 8]
a_1154ab:
    mov qword ptr [rsp + 8], rdx
a_1154b0:
    call qword ptr [rip + d_18a5e8]
a_1154b6:
    mov rdx, qword ptr [rsp + 8]
a_1154bb:
    mov qword ptr [rdx], rax
a_1154be:
    inc r13
a_1154c1:
    .byte 0xe9
    .long a_115433 - . - 4
a_1154c6:
    mov rdi, rbp
a_1154c9:
    call a_117bb9
a_1154ce:
    add rsp, 0x118
a_1154d5:
    pop rbx
a_1154d6:
    pop rbp
a_1154d7:
    pop r12
a_1154d9:
    pop r13
a_1154db:
    pop r14
a_1154dd:
    pop r15
a_1154df:
    ret
