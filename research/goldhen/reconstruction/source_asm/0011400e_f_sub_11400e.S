/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11400e, "ax"
    .globl f_sub_11400e
f_sub_11400e:
    .globl a_11400e
a_11400e:
    push r13
a_114010:
    push r12
a_114012:
    push rbp
a_114013:
    push rbx
a_114014:
    sub rsp, 0x28
a_114018:
    xor ebp, ebp
a_11401a:
    test dl, dl
a_11401c:
    mov dword ptr [rsp + 0x18], 0
a_114024:
    mov r12, rdi
a_114027:
    mov r13d, edx
a_11402a:
    .byte 0x74
    .byte (a_114043 - . - 1) & 0xff
a_11402c:
    lea rdi, [rsp + 0x18]
a_114031:
    mov qword ptr [rsp + 8], rsi
a_114036:
    call a_128110
a_11403b:
    mov rsi, qword ptr [rsp + 8]
a_114040:
    mov rbp, rax
a_114043:
    mov r9d, dword ptr [rsp + 0x18]
a_114048:
    xor edx, edx
a_11404a:
    mov rdi, r12
a_11404d:
    lea rcx, [rsp + 0x1c]
a_114052:
    mov r8, rbp
a_114055:
    mov dword ptr [rsp + 0x1c], 2
a_11405d:
    call a_137bc3
a_114062:
    not eax
a_114064:
    mov r12d, eax
a_114067:
    shr r12d, 0x1f
a_11406b:
    test rbp, rbp
a_11406e:
    .byte 0x74
    .byte (a_114095 - . - 1) & 0xff
a_114070:
    xor ebx, ebx
a_114072:
    test r13b, r13b
a_114075:
    .byte 0x74
    .byte (a_114095 - . - 1) & 0xff
a_114077:
    cmp dword ptr [rsp + 0x18], ebx
a_11407b:
    mov rax, qword ptr [rip + d_18a690]
a_114082:
    .byte 0x7e
    .byte (a_114090 - . - 1) & 0xff
a_114084:
    mov rdi, qword ptr [rbp + rbx*8]
a_114089:
    inc rbx
a_11408c:
    call rax
a_11408e:
    .byte 0xeb
    .byte (a_114077 - . - 1) & 0xff
a_114090:
    mov rdi, rbp
a_114093:
    call rax
a_114095:
    add rsp, 0x28
a_114099:
    mov eax, r12d
a_11409c:
    pop rbx
a_11409d:
    pop rbp
a_11409e:
    pop r12
a_1140a0:
    pop r13
a_1140a2:
    ret
