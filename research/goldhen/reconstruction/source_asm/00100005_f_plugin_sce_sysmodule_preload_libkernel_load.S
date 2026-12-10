/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100005, "ax"
    .globl f_plugin_sce_sysmodule_preload_libkernel_load
f_plugin_sce_sysmodule_preload_libkernel_load:
a_100005:
    endbr64
a_100009:
    push r13
a_10000b:
    push r12
a_10000d:
    push rbp
a_10000e:
    mov rbp, rsi
a_100011:
    push rbx
a_100012:
    mov rbx, rdi
a_100015:
    sub rsp, 0x418
a_10001c:
    call qword ptr [rip + 0x9c69e]
a_100022:
    cmp qword ptr [rbp + 8], 0
a_100027:
    mov qword ptr [rsp], 0
a_10002f:
    mov r13d, eax
a_100032:
    .byte 0x0f, 0x84
    .long a_1001cc - . - 4
a_100038:
    lea r12, [rsp + 0x10]
a_10003d:
    xor esi, esi
a_10003f:
    mov edx, 0x400
a_100044:
    mov rdi, r12
a_100047:
    call qword ptr [rip + 0x9c91b]
a_10004d:
    mov rdi, qword ptr [rbp + 8]
a_100051:
    mov rcx, rsp
a_100054:
    mov edx, 0x400
a_100059:
    mov rsi, r12
a_10005c:
    call qword ptr [rip + 0x9c846]
a_100062:
    mov rax, qword ptr [rbx + 8]
a_100066:
    lea rdi, [rax + 0x390]
a_10006d:
    call qword ptr [rip + 0x9c8dd]
a_100073:
    test rax, rax
a_100076:
    .byte 0x0f, 0x84
    .long a_1001cc - . - 4
a_10007c:
    mov rax, qword ptr [rbx + 8]
a_100080:
    mov edx, 4
a_100085:
    lea rsi, [rip + d_19ab77]
a_10008c:
    lea rdi, [rax + 0x390]
a_100093:
    call qword ptr [rip + 0x9c8c7]
a_100099:
    test eax, eax
a_10009b:
    .byte 0x0f, 0x84
    .long a_1001cc - . - 4
a_1000a1:
    mov edx, 0x25
a_1000a6:
    lea rsi, [rip + d_19ab7c]
a_1000ad:
    mov rdi, r12
a_1000b0:
    call qword ptr [rip + 0x9c8aa]
a_1000b6:
    test eax, eax
a_1000b8:
    .byte 0x75
    .byte (a_1000fe - . - 1) & 0xff
a_1000ba:
    mov rax, qword ptr [rbp + 0x10]
a_1000be:
    mov qword ptr [rsp + 8], 0
a_1000c7:
    mov rdi, qword ptr [rbx + 8]
a_1000cb:
    lea r12, [rsp + 8]
a_1000d0:
    mov rdx, r12
a_1000d3:
    mov rsi, qword ptr [rax]
a_1000d6:
    call a_10434a
a_1000db:
    cmp qword ptr [rsp + 8], 0
a_1000e1:
    .byte 0x0f, 0x84
    .long a_1001cc - . - 4
a_1000e7:
    mov rsi, qword ptr [rbp + 0x10]
a_1000eb:
    mov edx, 8
a_1000f0:
    mov rdi, r12
a_1000f3:
    call qword ptr [rip + 0x9c7a7]
a_1000f9:
    .byte 0xe9
    .long a_1001cc - . - 4
a_1000fe:
    mov edx, 0x11
a_100103:
    lea rsi, [rip + d_19aba2]
a_10010a:
    mov rdi, r12
a_10010d:
    call qword ptr [rip + 0x9c84d]
a_100113:
    test eax, eax
a_100115:
    .byte 0x0f, 0x85
    .long a_1001cc - . - 4
a_10011b:
    mov rdi, qword ptr [rbx + 8]
a_10011f:
    mov edx, 1
a_100124:
    lea rsi, [rip + d_19abb4]
a_10012b:
    call a_104425
a_100130:
    cmp dword ptr [rip + 0x9c4f1], 0
a_100137:
    .byte 0x74
    .byte (a_100160 - . - 1) & 0xff
a_100139:
    movsxd rdx, dword ptr [rip + d_196a90]
a_100140:
    mov ecx, 0xfeb
a_100145:
    mov rdi, qword ptr [rbx + 8]
a_100149:
    lea r8, [rip + d_19abde]
a_100150:
    shl rcx, 0x18
a_100154:
    lea rsi, [rip + d_1950f4]
a_10015b:
    call a_104a69
a_100160:
    cmp dword ptr [rip + 0x9c4c5], 0
a_100167:
    .byte 0x74
    .byte (a_100190 - . - 1) & 0xff
a_100169:
    movsxd rdx, dword ptr [rip + d_1950f0]
a_100170:
    mov ecx, 0x7f5
a_100175:
    mov rdi, qword ptr [rbx + 8]
a_100179:
    lea r8, [rip + d_19abed]
a_100180:
    shl rcx, 0x19
a_100184:
    lea rsi, [rip + d_193e48]
a_10018b:
    call a_104a69
a_100190:
    cmp dword ptr [rip + 0x9c48d], 0
a_100197:
    .byte 0x74
    .byte (a_1001ae - . - 1) & 0xff
a_100199:
    mov rdi, qword ptr [rbx + 8]
a_10019d:
    mov edx, 1
a_1001a2:
    lea rsi, [rip + d_19abfb]
a_1001a9:
    call a_104425
a_1001ae:
    cmp dword ptr [rip + 0x9c46b], 0
a_1001b5:
    .byte 0x74
    .byte (a_1001cc - . - 1) & 0xff
a_1001b7:
    mov rdi, qword ptr [rbx + 8]
a_1001bb:
    mov edx, 1
a_1001c0:
    lea rsi, [rip + d_19ac20]
a_1001c7:
    call a_104425
a_1001cc:
    add rsp, 0x418
a_1001d3:
    mov eax, r13d
a_1001d6:
    pop rbx
a_1001d7:
    pop rbp
a_1001d8:
    pop r12
a_1001da:
    pop r13
a_1001dc:
    ret
