/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100f92, "ax"
    .globl f_install_fake_self
f_install_fake_self:
    .globl a_100f92
a_100f92:
    endbr64
a_100f96:
    push r15
a_100f98:
    push r14
a_100f9a:
    push r13
a_100f9c:
    push r12
a_100f9e:
    push rbp
a_100f9f:
    push rbx
a_100fa0:
    sub rsp, 0x1f8
a_100fa7:
    xor eax, eax
a_100fa9:
    call a_113620
a_100fae:
    lea rdi, [rsp + 0x28]
a_100fb3:
    movzx esi, ax
a_100fb6:
    call a_105ffe
a_100fbb:
    mov edx, dword ptr [rsp + 0x30]
a_100fbf:
    mov r11d, dword ptr [rsp + 0x34]
a_100fc4:
    mov r10d, dword ptr [rsp + 0x38]
a_100fc9:
    mov r9d, dword ptr [rsp + 0x3c]
a_100fce:
    mov r8d, dword ptr [rsp + 0x40]
a_100fd3:
    mov dword ptr [rsp + 0x1c], edx
a_100fd7:
    mov ecx, dword ptr [rsp + 0x44]
a_100fdb:
    mov dword ptr [rsp + 0x18], r11d
a_100fe0:
    mov dword ptr [rsp + 0x14], r10d
a_100fe5:
    mov dword ptr [rsp + 0x10], r9d
a_100fea:
    mov dword ptr [rsp + 0xc], r8d
a_100fef:
    mov dword ptr [rsp + 8], ecx
a_100ff3:
    mov rax, cr0
a_100ff6:
    and rax, 0xfffffffffffeffff
a_100ffc:
    mov cr0, rax
a_100fff:
    xor eax, eax
a_101001:
    mov ebp, 0xfffffffb
a_101006:
    call a_113604
a_10100b:
    lea rsi, [rip - 0x366]
a_101012:
    mov rbx, rax
a_101015:
    mov rax, qword ptr [rip + 0x9b764]
a_10101c:
    mov rdi, qword ptr [rax + 0x4cb8]
a_101023:
    mov r14, qword ptr [rax + 0x4808]
a_10102a:
    mov r15, qword ptr [rax + 0x4838]
a_101031:
    mov r13, qword ptr [rax + 0x4898]
a_101038:
    mov r12, qword ptr [rax + 0x4868]
a_10103f:
    mov qword ptr [rsp], rdi
a_101043:
    call a_105d7a
a_101048:
    mov esi, dword ptr [rsp + 0x18]
a_10104c:
    mov eax, ebp
a_10104e:
    mov rdi, qword ptr [rsp]
a_101052:
    mov r11, rsi
a_101055:
    add rsi, rbx
a_101058:
    sub eax, r11d
a_10105b:
    mov byte ptr [rsi], 0xe8
a_10105e:
    add eax, edi
a_101060:
    mov rdi, r14
a_101063:
    sub eax, ebx
a_101065:
    mov dword ptr [rsi + 1], eax
a_101068:
    lea rsi, [rip - 0x50c]
a_10106f:
    call a_105d7a
a_101074:
    mov esi, dword ptr [rsp + 0x14]
a_101078:
    mov eax, ebp
a_10107a:
    mov rdi, r15
a_10107d:
    mov r10, rsi
a_101080:
    add rsi, rbx
a_101083:
    sub eax, r10d
a_101086:
    mov byte ptr [rsi], 0xe8
a_101089:
    add eax, r14d
a_10108c:
    sub eax, ebx
a_10108e:
    mov dword ptr [rsi + 1], eax
a_101091:
    mov esi, dword ptr [rsp + 0x10]
a_101095:
    mov eax, ebp
a_101097:
    mov r9, rsi
a_10109a:
    add rsi, rbx
a_10109d:
    sub eax, r9d
a_1010a0:
    mov byte ptr [rsi], 0xe8
a_1010a3:
    add eax, r14d
a_1010a6:
    sub eax, ebx
a_1010a8:
    mov dword ptr [rsi + 1], eax
a_1010ab:
    lea rsi, [rip - 0x45e]
a_1010b2:
    call a_105d7a
a_1010b7:
    mov esi, dword ptr [rsp + 0xc]
a_1010bb:
    mov eax, ebp
a_1010bd:
    mov rdi, r13
a_1010c0:
    mov r8, rsi
a_1010c3:
    add rsi, rbx
a_1010c6:
    sub eax, r8d
a_1010c9:
    mov byte ptr [rsi], 0xe8
a_1010cc:
    add eax, r15d
a_1010cf:
    sub eax, ebx
a_1010d1:
    mov dword ptr [rsi + 1], eax
a_1010d4:
    lea rsi, [rip + d_100e6f]
a_1010db:
    call a_105d7a
a_1010e0:
    mov esi, dword ptr [rsp + 8]
a_1010e4:
    mov eax, ebp
a_1010e6:
    mov rdi, r12
a_1010e9:
    mov rcx, rsi
a_1010ec:
    add rsi, rbx
a_1010ef:
    sub eax, ecx
a_1010f1:
    mov byte ptr [rsi], 0xe8
a_1010f4:
    add eax, r13d
a_1010f7:
    sub eax, ebx
a_1010f9:
    mov dword ptr [rsi + 1], eax
a_1010fc:
    lea rsi, [rip + d_100ada]
a_101103:
    call a_105d7a
a_101108:
    mov eax, dword ptr [rsp + 0x1c]
a_10110c:
    mov rdx, rax
a_10110f:
    add rax, rbx
a_101112:
    sub ebp, edx
a_101114:
    mov byte ptr [rax], 0xe8
a_101117:
    add ebp, r12d
a_10111a:
    sub ebp, ebx
a_10111c:
    mov dword ptr [rax + 1], ebp
a_10111f:
    mov rax, cr0
a_101122:
    or rax, 0x10000
a_101128:
    mov cr0, rax
a_10112b:
    add rsp, 0x1f8
a_101132:
    lea rdi, [rip + d_19ac76]
a_101139:
    pop rbx
a_10113a:
    xor eax, eax
a_10113c:
    pop rbp
a_10113d:
    pop r12
a_10113f:
    pop r13
a_101141:
    pop r14
a_101143:
    pop r15
a_101145:
    jmp qword ptr [rip + 0x9b845]
