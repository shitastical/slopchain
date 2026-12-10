/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c20c, "ax"
    .globl f_sub_18c20c
f_sub_18c20c:
    .globl a_18c20c
a_18c20c:
    endbr64
a_18c210:
    push r13
a_18c212:
    push r12
a_18c214:
    push rbp
a_18c215:
    xor edx, edx
a_18c217:
    sub rsp, 0x90
a_18c21e:
    xor esi, esi
a_18c220:
    mov r12, rdi
a_18c223:
    xor r13d, r13d
a_18c226:
    call a_18c83c
a_18c22b:
    cmp eax, -1
a_18c22e:
    .byte 0x75
    .byte (a_18c244 - . - 1) & 0xff
a_18c230:
    add rsp, 0x90
a_18c237:
    mov eax, r13d
a_18c23a:
    pop rbp
a_18c23b:
    pop r12
a_18c23d:
    pop r13
a_18c23f:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18c244:
    lea rsi, [rsp + 0x10]
a_18c249:
    mov rdi, r12
a_18c24c:
    mov ebp, eax
a_18c24e:
    call a_18c8c0
a_18c253:
    cmp qword ptr [rsp + 0x58], 3
a_18c259:
    .byte 0x7f
    .byte (a_18c274 - . - 1) & 0xff
a_18c25b:
    mov edi, ebp
a_18c25d:
    call a_18c848
a_18c262:
    add rsp, 0x90
a_18c269:
    mov eax, r13d
a_18c26c:
    pop rbp
a_18c26d:
    pop r12
a_18c26f:
    pop r13
a_18c271:
    ret
    .byte 0x66, 0x90
a_18c274:
    lea rsi, [rsp + 8]
a_18c279:
    mov edx, 4
a_18c27e:
    mov edi, ebp
a_18c280:
    call a_18c824
a_18c285:
    cmp dword ptr [rsp + 8], 0x1d3d154f
a_18c28d:
    .byte 0x75
    .byte (a_18c25b - . - 1) & 0xff
a_18c28f:
    cmp qword ptr [rsp + 0x58], 0x19
a_18c295:
    .byte 0x7e
    .byte (a_18c25b - . - 1) & 0xff
a_18c297:
    xor edx, edx
a_18c299:
    mov esi, 0x18
a_18c29e:
    mov edi, ebp
a_18c2a0:
    call a_18c8f0
a_18c2a5:
    mov edx, 2
a_18c2aa:
    lea rsi, [rsp + 6]
a_18c2af:
    mov edi, ebp
a_18c2b1:
    call a_18c824
a_18c2b6:
    movzx eax, word ptr [rsp + 6]
a_18c2bb:
    inc eax
a_18c2bd:
    shl eax, 5
a_18c2c0:
    lea edx, [rax + 4]
a_18c2c3:
    movsxd rdx, edx
a_18c2c6:
    cmp qword ptr [rsp + 0x58], rdx
a_18c2cb:
    .byte 0x7c
    .byte (a_18c25b - . - 1) & 0xff
a_18c2cd:
    xor edx, edx
a_18c2cf:
    movsxd rsi, eax
a_18c2d2:
    mov edi, ebp
a_18c2d4:
    xor r13d, r13d
a_18c2d7:
    call a_18c8f0
a_18c2dc:
    lea rsi, [rsp + 0xc]
a_18c2e1:
    mov edx, 4
a_18c2e6:
    mov edi, ebp
a_18c2e8:
    call a_18c824
a_18c2ed:
    cmp dword ptr [rsp + 0xc], 0x464c457f
a_18c2f5:
    sete r13b
a_18c2f9:
    .byte 0xe9
    .long a_18c25b - . - 4
