/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18cc14, "ax"
    .globl f_extensions_mdtm_mlst_unique
f_extensions_mdtm_mlst_unique:
a_18cc14:
    endbr64
a_18cc18:
    push r14
a_18cc1a:
    push r13
a_18cc1c:
    push r12
a_18cc1e:
    push rbp
a_18cc1f:
    push rbx
a_18cc20:
    lea r13, [rip + d_192ed0]
a_18cc27:
    sub rsp, 0x500
a_18cc2e:
    lea r12, [rip + 0x7307]
a_18cc35:
    lea rbp, [rip + 0x7420]
a_18cc3c:
    mov rbx, rdi
a_18cc3f:
    mov rdi, r13
a_18cc42:
    mov r14, qword ptr [r12]
a_18cc46:
    call qword ptr [rbp]
a_18cc49:
    mov rsi, r13
a_18cc4c:
    mov edi, dword ptr [rbx + 8]
a_18cc4f:
    lea r13, [rip + d_192ee2]
a_18cc56:
    mov rdx, rax
a_18cc59:
    mov ecx, 0x20000
a_18cc5e:
    call r14
a_18cc61:
    mov r14, qword ptr [r12]
a_18cc65:
    mov rdi, r13
a_18cc68:
    call qword ptr [rbp]
a_18cc6b:
    mov edi, dword ptr [rbx + 8]
a_18cc6e:
    mov rsi, r13
a_18cc71:
    mov rdx, rax
a_18cc74:
    mov ecx, 0x20000
a_18cc79:
    call r14
a_18cc7c:
    lea rax, [rip + 0x7229]
a_18cc83:
    lea rcx, [rip + d_192ece]
a_18cc8a:
    mov edx, dword ptr [rbx + 0xd64]
a_18cc90:
    mov esi, dword ptr [rbx + 0xd60]
a_18cc96:
    mov r8d, dword ptr [rbx + 0xd68]
a_18cc9d:
    mov r10, qword ptr [rax]
a_18cca0:
    lea rax, [rip + d_19320d]
a_18cca7:
    mov r9d, dword ptr [rbx + 0xd50]
a_18ccae:
    test edx, edx
a_18ccb0:
    mov r13d, dword ptr [rbx + 0xd5c]
a_18ccb7:
    mov r11, rax
a_18ccba:
    cmovne r11, rcx
a_18ccbe:
    mov r14d, dword ptr [rbx + 0xd54]
a_18ccc5:
    test esi, esi
a_18ccc7:
    mov rdi, rax
a_18ccca:
    mov rsi, rax
a_18cccd:
    cmovne rdi, rcx
a_18ccd1:
    test r8d, r8d
a_18ccd4:
    cmovne rsi, rcx
a_18ccd8:
    mov rdx, rax
a_18ccdb:
    test r9d, r9d
a_18ccde:
    mov r9, rax
a_18cce1:
    cmovne rdx, rcx
a_18cce5:
    test r13d, r13d
a_18cce8:
    mov r13d, dword ptr [rbx + 0xd58]
a_18ccef:
    cmovne r9, rcx
a_18ccf3:
    mov r8, rax
a_18ccf6:
    test r14d, r14d
a_18ccf9:
    cmovne r8, rcx
a_18ccfd:
    test r13d, r13d
a_18cd00:
    mov r13, rsp
a_18cd03:
    cmove rcx, rax
a_18cd07:
    push r11
a_18cd09:
    xor eax, eax
a_18cd0b:
    push rdi
a_18cd0c:
    mov rdi, r13
a_18cd0f:
    push rsi
a_18cd10:
    mov esi, 0x4ff
a_18cd15:
    push rdx
a_18cd16:
    lea rdx, [rip + d_1932a4]
a_18cd1d:
    call r10
a_18cd20:
    mov rsp, r13
a_18cd23:
    mov r14, qword ptr [r12]
a_18cd27:
    mov rdi, r13
a_18cd2a:
    call qword ptr [rbp]
a_18cd2d:
    mov rsi, r13
a_18cd30:
    mov edi, dword ptr [rbx + 8]
a_18cd33:
    lea r13, [rip + d_192eea]
a_18cd3a:
    mov rdx, rax
a_18cd3d:
    mov ecx, 0x20000
a_18cd42:
    call r14
a_18cd45:
    mov r14, qword ptr [r12]
a_18cd49:
    mov rdi, r13
a_18cd4c:
    call qword ptr [rbp]
a_18cd4f:
    mov rsi, r13
a_18cd52:
    mov edi, dword ptr [rbx + 8]
a_18cd55:
    lea r13, [rip + d_192ef9]
a_18cd5c:
    mov rdx, rax
a_18cd5f:
    mov ecx, 0x20000
a_18cd64:
    call r14
a_18cd67:
    mov r14, qword ptr [r12]
a_18cd6b:
    mov rdi, r13
a_18cd6e:
    call qword ptr [rbp]
a_18cd71:
    mov rsi, r13
a_18cd74:
    mov edi, dword ptr [rbx + 8]
a_18cd77:
    lea r13, [rip + d_192f07]
a_18cd7e:
    mov rdx, rax
a_18cd81:
    mov ecx, 0x20000
a_18cd86:
    call r14
a_18cd89:
    mov r14, qword ptr [r12]
a_18cd8d:
    mov rdi, r13
a_18cd90:
    call qword ptr [rbp]
a_18cd93:
    mov rsi, r13
a_18cd96:
    mov edi, dword ptr [rbx + 8]
a_18cd99:
    lea r13, [rip + d_192f15]
a_18cda0:
    mov rdx, rax
a_18cda3:
    mov ecx, 0x20000
a_18cda8:
    call r14
a_18cdab:
    mov r14, qword ptr [r12]
a_18cdaf:
    mov rdi, r13
a_18cdb2:
    call qword ptr [rbp]
a_18cdb5:
    mov edi, dword ptr [rbx + 8]
a_18cdb8:
    mov rsi, r13
a_18cdbb:
    mov rdx, rax
a_18cdbe:
    mov ecx, 0x20000
a_18cdc3:
    call r14
a_18cdc6:
    mov r13, qword ptr [r12]
a_18cdca:
    lea r12, [rip + d_192f1d]
a_18cdd1:
    mov rdi, r12
a_18cdd4:
    call qword ptr [rbp]
a_18cdd7:
    mov edi, dword ptr [rbx + 8]
a_18cdda:
    add rsp, 0x500
a_18cde1:
    pop rbx
a_18cde2:
    mov rdx, rax
a_18cde5:
    pop rbp
a_18cde6:
    mov rsi, r12
a_18cde9:
    mov rax, r13
a_18cdec:
    pop r12
a_18cdee:
    pop r13
a_18cdf0:
    mov ecx, 0x20000
a_18cdf5:
    pop r14
a_18cdf7:
    jmp rax
