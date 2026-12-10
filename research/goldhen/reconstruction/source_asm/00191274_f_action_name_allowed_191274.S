/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_191274, "ax"
    .globl f_action_name_allowed_191274
f_action_name_allowed_191274:
a_191274:
    endbr64
a_191278:
    push r12
a_19127a:
    push rbp
a_19127b:
    push rbx
a_19127c:
    mov rbp, rdi
a_19127f:
    sub rsp, 0x400
a_191286:
    mov r9, qword ptr [rdi + 0x538]
a_19128d:
    lea rax, [rip + 0x2c18]
a_191294:
    test r9, r9
a_191297:
    mov r10, qword ptr [rax]
a_19129a:
    .byte 0x0f, 0x84
    .long a_19136c - . - 4
a_1912a0:
    cmp byte ptr [r9], 0x2f
a_1912a4:
    .byte 0x74
    .byte (a_19130c - . - 1) & 0xff
a_1912a6:
    cmp byte ptr [rdi + 0x541], 0
a_1912ad:
    lea rax, [rip + d_19305a]
a_1912b4:
    lea r8, [rip + d_19320d]
a_1912bb:
    mov r12, rsp
a_1912be:
    lea rcx, [rdi + 0x540]
a_1912c5:
    lea rdx, [rip + d_1931f3]
a_1912cc:
    mov esi, 0x400
a_1912d1:
    cmovne r8, rax
a_1912d5:
    mov rdi, r12
a_1912d8:
    xor eax, eax
a_1912da:
    call r10
a_1912dd:
    test eax, eax
a_1912df:
    .byte 0x78
    .byte (a_1912ea - . - 1) & 0xff
a_1912e1:
    inc eax
a_1912e3:
    cmp eax, 0x400
a_1912e8:
    .byte 0x77
    .byte (a_19132c - . - 1) & 0xff
a_1912ea:
    mov qword ptr [rbp + 0xd40], 0xffffffffffffffff
a_1912f5:
    mov rsi, r12
a_1912f8:
    mov rdi, rbp
a_1912fb:
    call a_190e74
a_191300:
    add rsp, 0x400
a_191307:
    pop rbx
a_191308:
    pop rbp
a_191309:
    pop r12
a_19130b:
    ret
a_19130c:
    mov r12, rsp
a_19130f:
    mov rcx, r9
a_191312:
    lea rdx, [rip + d_193273]
a_191319:
    mov esi, 0x400
a_19131e:
    mov rdi, r12
a_191321:
    xor eax, eax
a_191323:
    call r10
a_191326:
    .byte 0xeb
    .byte (a_1912dd - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_19132c:
    lea rax, [rip + 0x2c09]
a_191333:
    lea r12, [rip + d_1934a4]
a_19133a:
    mov rdi, r12
a_19133d:
    mov rbx, qword ptr [rax]
a_191340:
    lea rax, [rip + 0x2d15]
a_191347:
    call qword ptr [rax]
a_191349:
    mov edi, dword ptr [rbp + 8]
a_19134c:
    mov rsi, r12
a_19134f:
    mov rdx, rax
a_191352:
    mov ecx, 0x20000
a_191357:
    call rbx
a_191359:
    add rsp, 0x400
a_191360:
    pop rbx
a_191361:
    pop rbp
a_191362:
    pop r12
a_191364:
    ret
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_19136c:
    lea rcx, [rdi + 0x540]
a_191373:
    mov r12, rsp
a_191376:
    .byte 0xeb
    .byte (a_191312 - . - 1) & 0xff
