/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ffd8, "ax"
    .globl f_binloader_pay_loader_auto_run_load
f_binloader_pay_loader_auto_run_load:
a_11ffd8:
    endbr64
a_11ffdc:
    push r15
a_11ffde:
    push r14
a_11ffe0:
    push r13
a_11ffe2:
    push r12
a_11ffe4:
    push rbp
a_11ffe5:
    push rbx
a_11ffe6:
    sub rsp, 0x218
a_11ffed:
    mov edx, 0x1e
a_11fff2:
    lea rsi, [rip + d_18772e]
a_11fff9:
    mov r12, rdi
a_11fffc:
    lea rdi, [rip + d_187746]
a_120003:
    call a_1276ce
a_120008:
    mov rdi, rax
a_12000b:
    call a_127450
a_120010:
    call a_11fb0c
a_120015:
    mov rbx, qword ptr [rip + d_18aa08]
a_12001c:
    test rbx, rbx
a_12001f:
    .byte 0x0f, 0x84
    .long a_120134 - . - 4
a_120025:
    lea r13, [rip + d_185706]
a_12002c:
    mov rax, qword ptr [rbx + 0x10]
a_120030:
    mov rbp, qword ptr [rax]
a_120033:
    test rbp, rbp
a_120036:
    .byte 0x0f, 0x84
    .long a_12010a - . - 4
a_12003c:
    mov esi, 0x2f
a_120041:
    mov rdi, rbp
a_120044:
    call qword ptr [rip + d_18a5e0]
a_12004a:
    mov r14, rbp
a_12004d:
    test rax, rax
a_120050:
    .byte 0x74
    .byte (a_120056 - . - 1) & 0xff
a_120052:
    lea r14, [rax + 1]
a_120056:
    mov edx, 6
a_12005b:
    mov rsi, r13
a_12005e:
    mov rdi, rbp
a_120061:
    lea r15, [rbp + 5]
a_120065:
    call qword ptr [rip + d_18a630]
a_12006b:
    test eax, eax
a_12006d:
    .byte 0x74
    .byte (a_12008f - . - 1) & 0xff
a_12006f:
    mov edx, 5
a_120074:
    lea rsi, [rip + d_187762]
a_12007b:
    mov rdi, rbp
a_12007e:
    mov r15, rbp
a_120081:
    call qword ptr [rip + d_18a630]
a_120087:
    test eax, eax
a_120089:
    .byte 0x75
    .byte (a_12008f - . - 1) & 0xff
a_12008b:
    lea r15, [rbp + 4]
a_12008f:
    lea r8, [rsp + 0x10]
a_120094:
    mov rdi, rbp
a_120097:
    mov rsi, r8
a_12009a:
    mov qword ptr [rsp + 8], r8
a_12009f:
    call a_120752
a_1200a4:
    mov r8, qword ptr [rsp + 8]
a_1200a9:
    mov rdx, r15
a_1200ac:
    mov rsi, r14
a_1200af:
    lea rcx, [rip + d_188e82]
a_1200b6:
    mov rdi, rbp
a_1200b9:
    call a_126eec
a_1200be:
    mov rdi, rax
a_1200c1:
    call a_127450
a_1200c6:
    mov edi, 0x30
a_1200cb:
    call a_11c085
a_1200d0:
    mov rdi, qword ptr [rip + d_18a948]
a_1200d7:
    mov rsi, rbp
a_1200da:
    mov dword ptr [rax], 0
a_1200e0:
    mov byte ptr [rax + 0x10], 1
a_1200e4:
    mov rdx, rax
a_1200e7:
    lea rax, [rip + d_120402]
a_1200ee:
    mov qword ptr [rdx + 0x20], 0
a_1200f6:
    mov qword ptr [rdx + 0x18], rax
a_1200fa:
    lea rax, [rip + d_11fccd]
a_120101:
    mov qword ptr [rdx + 0x28], rax
a_120105:
    call a_11bd1f
a_12010a:
    mov rbx, qword ptr [rbx]
a_12010d:
    test rbx, rbx
a_120110:
    .byte 0x0f, 0x85
    .long a_12002c - . - 4
a_120116:
    add rsp, 0x218
a_12011d:
    mov rdi, r12
a_120120:
    pop rbx
a_120121:
    mov esi, 1
a_120126:
    pop rbp
a_120127:
    pop r12
a_120129:
    pop r13
a_12012b:
    pop r14
a_12012d:
    pop r15
a_12012f:
    jmp a_11fda4
a_120134:
    add rsp, 0x218
a_12013b:
    mov rdi, r12
a_12013e:
    pop rbx
a_12013f:
    pop rbp
a_120140:
    pop r12
a_120142:
    pop r13
a_120144:
    pop r14
a_120146:
    pop r15
a_120148:
    jmp a_11ffaa
