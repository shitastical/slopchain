/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_134986, "ax"
    .globl f_sub_134986
f_sub_134986:
a_134986:
    endbr64
a_13498a:
    push r13
a_13498c:
    push r12
a_13498e:
    push rbx
a_13498f:
    mov ebx, r8d
a_134992:
    sub rsp, 0x20
a_134996:
    mov r12, rdx
a_134999:
    mov r13, rcx
a_13499c:
    xor edx, edx
a_13499e:
    lea r8, [rsp + 0x1c]
a_1349a3:
    mov ecx, ebx
a_1349a5:
    mov qword ptr [rsp + 8], r9
a_1349aa:
    mov qword ptr [rsp], rdi
a_1349ae:
    call a_131239
a_1349b3:
    test eax, eax
a_1349b5:
    .byte 0x74
    .byte (a_1349db - . - 1) & 0xff
a_1349b7:
    push 0
a_1349b9:
    push qword ptr [rsp + 0x48]
a_1349bd:
    mov r9, qword ptr [rsp + 0x18]
a_1349c2:
    mov rcx, r13
a_1349c5:
    mov esi, dword ptr [rsp + 0x2c]
a_1349c9:
    mov rdx, r12
a_1349cc:
    mov rdi, qword ptr [rsp + 0x10]
a_1349d1:
    mov r8d, ebx
a_1349d4:
    call a_1345c0
a_1349d9:
    pop rdx
a_1349da:
    pop rcx
a_1349db:
    add rsp, 0x20
a_1349df:
    pop rbx
a_1349e0:
    pop r12
a_1349e2:
    pop r13
a_1349e4:
    ret
