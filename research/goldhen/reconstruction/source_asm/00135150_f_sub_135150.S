/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_135150, "ax"
    .globl f_sub_135150
f_sub_135150:
a_135150:
    endbr64
a_135154:
    push r13
a_135156:
    push r12
a_135158:
    push rbx
a_135159:
    mov ebx, r8d
a_13515c:
    sub rsp, 0x20
a_135160:
    mov r12, rdx
a_135163:
    mov r13, rcx
a_135166:
    xor edx, edx
a_135168:
    lea r8, [rsp + 0x1c]
a_13516d:
    mov ecx, ebx
a_13516f:
    mov qword ptr [rsp + 8], rdi
a_135174:
    call a_131239
a_135179:
    test eax, eax
a_13517b:
    .byte 0x74
    .byte (a_13519a - . - 1) & 0xff
a_13517d:
    mov esi, dword ptr [rsp + 0x1c]
a_135181:
    mov r8d, ebx
a_135184:
    mov rdi, qword ptr [rsp + 8]
a_135189:
    add rsp, 0x20
a_13518d:
    pop rbx
a_13518e:
    mov rcx, r13
a_135191:
    mov rdx, r12
a_135194:
    pop r12
a_135196:
    pop r13
a_135198:
    .byte 0xeb, 0x89  # a_135123
a_13519a:
    add rsp, 0x20
a_13519e:
    xor eax, eax
a_1351a0:
    pop rbx
a_1351a1:
    pop r12
a_1351a3:
    pop r13
a_1351a5:
    ret
