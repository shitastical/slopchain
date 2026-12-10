/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1951c7, "ax"
    .globl f_sub_1951c7
f_sub_1951c7:
    .globl a_1951c7
a_1951c7:
    push r13
a_1951c9:
    push r12
a_1951cb:
    mov r12, rsi
a_1951ce:
    push rbp
a_1951cf:
    push rbx
a_1951d0:
    push rcx
a_1951d1:
    mov esi, dword ptr [rdi + 0x10]
a_1951d4:
    mov rbp, rdx
a_1951d7:
    mov ecx, 0xa
a_1951dc:
    mov r13, rdi
a_1951df:
    mov eax, esi
a_1951e1:
    cdq
a_1951e2:
    idiv ecx
a_1951e4:
    test edx, edx
a_1951e6:
    .byte 0x75
    .byte (a_195200 - . - 1) & 0xff
a_1951e8:
    add esi, 0xa
a_1951eb:
    mov rdi, qword ptr [rdi + 8]
a_1951ef:
    movsxd rsi, esi
a_1951f2:
    shl rsi, 4
a_1951f6:
    call qword ptr [rip + 0x18f8]
a_1951fc:
    mov qword ptr [r13 + 8], rax
a_195200:
    movsxd rbx, dword ptr [r13 + 0x10]
a_195204:
    mov rdi, r12
a_195207:
    lea eax, [rbx + 1]
a_19520a:
    shl rbx, 4
a_19520e:
    mov dword ptr [r13 + 0x10], eax
a_195212:
    add rbx, qword ptr [r13 + 8]
a_195216:
    mov r13, qword ptr [rip + d_196ab4]
a_19521d:
    call qword ptr [rip + 0x1921]
a_195223:
    lea rdi, [rax + 1]
a_195227:
    call r13
a_19522a:
    mov r13, qword ptr [rip + d_196ab4]
a_195231:
    mov rdi, rbp
a_195234:
    mov qword ptr [rbx], rax
a_195237:
    call qword ptr [rip + 0x1907]
a_19523d:
    lea rdi, [rax + 1]
a_195241:
    call r13
a_195244:
    mov rdi, qword ptr [rbx]
a_195247:
    mov rsi, r12
a_19524a:
    mov qword ptr [rbx + 8], rax
a_19524e:
    call qword ptr [rip + d_196a94]
a_195254:
    mov rdi, qword ptr [rbx + 8]
a_195258:
    mov rsi, rbp
a_19525b:
    pop rax
a_19525c:
    pop rbx
a_19525d:
    pop rbp
a_19525e:
    pop r12
a_195260:
    pop r13
a_195262:
    jmp qword ptr [rip + d_196a94]
