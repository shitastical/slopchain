/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_133f7a, "ax"
    .globl f_sub_133f7a
f_sub_133f7a:
    .globl a_133f7a
a_133f7a:
    endbr64
a_133f7e:
    push r14
a_133f80:
    push r13
a_133f82:
    push r12
a_133f84:
    push rbp
a_133f85:
    push rbx
a_133f86:
    sub rsp, 0x1000
a_133f8d:
    or qword ptr [rsp], 0
a_133f92:
    lea rax, [rip - 0x829e]
a_133f99:
    mov r12d, ecx
a_133f9c:
    mov rbp, rdx
a_133f9f:
    and r12d, 0x8000
a_133fa6:
    mov qword ptr [rdi + 0x50], rax
a_133faa:
    mov qword ptr [rdi + 0x58], 0
a_133fb2:
    mov rbx, rdi
a_133fb5:
    mov r13, rsi
a_133fb8:
    mov edx, ecx
a_133fba:
    .byte 0x74
    .byte (a_133fc7 - . - 1) & 0xff
a_133fbc:
    lea rax, [rip - 0x855b]
a_133fc3:
    mov qword ptr [rdi + 0x48], rax
a_133fc7:
    mov qword ptr [rbx + 0x60], rbx
a_133fcb:
    mov rsi, rbp
a_133fce:
    mov rdi, rbx
a_133fd1:
    call a_131933
a_133fd6:
    test eax, eax
a_133fd8:
    .byte 0x0f, 0x84
    .long a_134083 - . - 4
a_133fde:
    test r12d, r12d
a_133fe1:
    lea rax, [rip + d_188e92]
a_133fe8:
    lea rsi, [rip + d_188e8e]
a_133fef:
    mov rdi, r13
a_133ff2:
    cmove rsi, rax
a_133ff6:
    call qword ptr [rip + d_18a580]
a_133ffc:
    test rax, rax
a_133fff:
    .byte 0x75
    .byte (a_134012 - . - 1) & 0xff
a_134001:
    mov rdi, rbx
a_134004:
    call a_133f6c
a_134009:
    mov dword ptr [rbx + 0x1c], 0x11
a_134010:
    .byte 0xeb
    .byte (a_134072 - . - 1) & 0xff
a_134012:
    mov rdx, qword ptr [rbx + 0x68]
a_134016:
    test rbp, rbp
a_134019:
    mov qword ptr [rdx + 0x70], rax
a_13401d:
    mov eax, 1
a_134022:
    mov dword ptr [rbx + 0x18], 4
a_134029:
    .byte 0x74
    .byte (a_134083 - . - 1) & 0xff
a_13402b:
    mov r13, rsp
a_13402e:
    mov edx, 0x1000
a_134033:
    xor esi, esi
a_134035:
    mov rdi, r13
a_134038:
    call qword ptr [rip + d_18a650]
a_13403e:
    xor r14d, r14d
a_134041:
    mov r12d, 0x1000
a_134047:
    mov rdi, qword ptr [rbx + 0x60]
a_13404b:
    cmp rbp, r12
a_13404e:
    cmovbe r12, rbp
a_134052:
    mov rdx, r13
a_134055:
    mov rcx, r12
a_134058:
    mov rsi, r14
a_13405b:
    call qword ptr [rbx + 0x50]
a_13405e:
    cmp rax, r12
a_134061:
    .byte 0x74
    .byte (a_134076 - . - 1) & 0xff
a_134063:
    mov rdi, rbx
a_134066:
    call a_133f6c
a_13406b:
    mov dword ptr [rbx + 0x1c], 0x13
a_134072:
    xor eax, eax
a_134074:
    .byte 0xeb
    .byte (a_134083 - . - 1) & 0xff
a_134076:
    add r14, rax
a_134079:
    sub rbp, rax
a_13407c:
    .byte 0x75
    .byte (a_134041 - . - 1) & 0xff
a_13407e:
    mov eax, 1
a_134083:
    add rsp, 0x1000
a_13408a:
    pop rbx
a_13408b:
    pop rbp
a_13408c:
    pop r12
a_13408e:
    pop r13
a_134090:
    pop r14
a_134092:
    ret
