/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18db34, "ax"
    .globl f_unique_modify_unix_owner
f_unique_modify_unix_owner:
    .globl a_18db34
a_18db34:
    push r14
a_18db36:
    push r13
a_18db38:
    push r12
a_18db3a:
    push rbp
a_18db3b:
    push rbx
a_18db3c:
    mov rbx, rdi
a_18db3f:
    sub rsp, 0xa00
a_18db46:
    test rsi, rsi
a_18db49:
    mov qword ptr [rdi + 0xd50], 0
a_18db54:
    mov qword ptr [rdi + 0xd58], 0
a_18db5f:
    mov qword ptr [rdi + 0xd60], 0
a_18db6a:
    mov dword ptr [rdi + 0xd68], 0
a_18db74:
    mov byte ptr [rsp], 0
a_18db78:
    .byte 0x0f, 0x84
    .long a_18dd7c - . - 4
a_18db7e:
    cmp byte ptr [rsi + 1], 0
a_18db82:
    mov rbp, rsi
a_18db85:
    lea r12, [rsi + 1]
a_18db89:
    .byte 0x0f, 0x84
    .long a_18dd7c - . - 4
a_18db8f:
    lea r14, [rip + d_1930fe]
a_18db96:
    mov rdi, r12
a_18db99:
    mov rsi, r14
a_18db9c:
    mov r13, rsp
a_18db9f:
    call a_18da74
a_18dba4:
    test rax, rax
a_18dba7:
    .byte 0x74
    .byte (a_18dbc5 - . - 1) & 0xff
a_18dba9:
    lea rax, [rip + 0x637c]
a_18dbb0:
    mov r13, rsp
a_18dbb3:
    mov dword ptr [rbx + 0xd58], 1
a_18dbbd:
    mov rsi, r14
a_18dbc0:
    mov rdi, r13
a_18dbc3:
    call qword ptr [rax]
a_18dbc5:
    cmp byte ptr [rbp + 1], 0
a_18dbc9:
    .byte 0x0f, 0x84
    .long a_18dd19 - . - 4
a_18dbcf:
    lea r14, [rip + d_193104]
a_18dbd6:
    mov rdi, r12
a_18dbd9:
    mov rsi, r14
a_18dbdc:
    call a_18da74
a_18dbe1:
    test rax, rax
a_18dbe4:
    .byte 0x74
    .byte (a_18dbff - . - 1) & 0xff
a_18dbe6:
    lea rax, [rip + 0x633f]
a_18dbed:
    mov dword ptr [rbx + 0xd54], 1
a_18dbf7:
    mov rsi, r14
a_18dbfa:
    mov rdi, r13
a_18dbfd:
    call qword ptr [rax]
a_18dbff:
    cmp byte ptr [rbp + 1], 0
a_18dc03:
    .byte 0x0f, 0x84
    .long a_18dd19 - . - 4
a_18dc09:
    lea r14, [rip + d_19310a]
a_18dc10:
    mov rdi, r12
a_18dc13:
    mov rsi, r14
a_18dc16:
    call a_18da74
a_18dc1b:
    test rax, rax
a_18dc1e:
    .byte 0x74
    .byte (a_18dc39 - . - 1) & 0xff
a_18dc20:
    lea rax, [rip + 0x6305]
a_18dc27:
    mov dword ptr [rbx + 0xd5c], 1
a_18dc31:
    mov rsi, r14
a_18dc34:
    mov rdi, r13
a_18dc37:
    call qword ptr [rax]
a_18dc39:
    cmp byte ptr [rbp + 1], 0
a_18dc3d:
    .byte 0x0f, 0x84
    .long a_18dd19 - . - 4
a_18dc43:
    lea r14, [rip + d_193112]
a_18dc4a:
    mov rdi, r12
a_18dc4d:
    mov rsi, r14
a_18dc50:
    call a_18da74
a_18dc55:
    test rax, rax
a_18dc58:
    .byte 0x74
    .byte (a_18dc73 - . - 1) & 0xff
a_18dc5a:
    lea rax, [rip + 0x62cb]
a_18dc61:
    mov dword ptr [rbx + 0xd50], 1
a_18dc6b:
    mov rsi, r14
a_18dc6e:
    mov rdi, r13
a_18dc71:
    call qword ptr [rax]
a_18dc73:
    cmp byte ptr [rbp + 1], 0
a_18dc77:
    .byte 0x0f, 0x84
    .long a_18dd19 - . - 4
a_18dc7d:
    lea r14, [rip + d_19311a]
a_18dc84:
    mov rdi, r12
a_18dc87:
    mov rsi, r14
a_18dc8a:
    call a_18da74
a_18dc8f:
    test rax, rax
a_18dc92:
    .byte 0x74
    .byte (a_18dcad - . - 1) & 0xff
a_18dc94:
    lea rax, [rip + 0x6291]
a_18dc9b:
    mov dword ptr [rbx + 0xd68], 1
a_18dca5:
    mov rsi, r14
a_18dca8:
    mov rdi, r13
a_18dcab:
    call qword ptr [rax]
a_18dcad:
    cmp byte ptr [rbp + 1], 0
a_18dcb1:
    .byte 0x74
    .byte (a_18dd19 - . - 1) & 0xff
a_18dcb3:
    lea r14, [rip + d_193126]
a_18dcba:
    mov rdi, r12
a_18dcbd:
    mov rsi, r14
a_18dcc0:
    call a_18da74
a_18dcc5:
    test rax, rax
a_18dcc8:
    .byte 0x74
    .byte (a_18dce3 - . - 1) & 0xff
a_18dcca:
    lea rax, [rip + 0x625b]
a_18dcd1:
    mov dword ptr [rbx + 0xd60], 1
a_18dcdb:
    mov rsi, r14
a_18dcde:
    mov rdi, r13
a_18dce1:
    call qword ptr [rax]
a_18dce3:
    cmp byte ptr [rbp + 1], 0
a_18dce7:
    .byte 0x74
    .byte (a_18dd19 - . - 1) & 0xff
a_18dce9:
    lea rbp, [rip + d_193132]
a_18dcf0:
    mov rdi, r12
a_18dcf3:
    mov rsi, rbp
a_18dcf6:
    call a_18da74
a_18dcfb:
    test rax, rax
a_18dcfe:
    .byte 0x74
    .byte (a_18dd19 - . - 1) & 0xff
a_18dd00:
    lea rax, [rip + 0x6225]
a_18dd07:
    mov dword ptr [rbx + 0xd64], 1
a_18dd11:
    mov rsi, rbp
a_18dd14:
    mov rdi, r13
a_18dd17:
    call qword ptr [rax]
a_18dd19:
    lea r8, [rip + 0x618c]
a_18dd20:
    lea rbp, [rsp + 0x500]
a_18dd28:
    mov rcx, r13
a_18dd2b:
    lea rdx, [rip + d_19313d]
a_18dd32:
    mov esi, 0x4ff
a_18dd37:
    mov rdi, rbp
a_18dd3a:
    xor eax, eax
a_18dd3c:
    call qword ptr [r8]
a_18dd3f:
    lea rax, [rip + 0x61f6]
a_18dd46:
    mov rdi, rbp
a_18dd49:
    mov r12, qword ptr [rax]
a_18dd4c:
    lea rax, [rip + 0x6309]
a_18dd53:
    call qword ptr [rax]
a_18dd55:
    mov edi, dword ptr [rbx + 8]
a_18dd58:
    mov rsi, rbp
a_18dd5b:
    mov rdx, rax
a_18dd5e:
    mov ecx, 0x20000
a_18dd63:
    call r12
a_18dd66:
    add rsp, 0xa00
a_18dd6d:
    pop rbx
a_18dd6e:
    pop rbp
a_18dd6f:
    pop r12
a_18dd71:
    pop r13
a_18dd73:
    pop r14
a_18dd75:
    ret
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18dd7c:
    mov r13, rsp
a_18dd7f:
    .byte 0xeb
    .byte (a_18dd19 - . - 1) & 0xff
