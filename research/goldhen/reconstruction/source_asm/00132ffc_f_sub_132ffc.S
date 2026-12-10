/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_132ffc, "ax"
    .globl f_sub_132ffc
f_sub_132ffc:
    .globl a_132ffc
a_132ffc:
    endbr64
a_133000:
    push rax
a_133001:
    mov eax, dword ptr [rsp + 0x40]
a_133005:
    push rax
a_133006:
    push qword ptr [rsp + 0x40]
a_13300a:
    mov eax, dword ptr [rsp + 0x40]
a_13300e:
    push rax
a_13300f:
    push qword ptr [rsp + 0x40]
a_133013:
    mov eax, dword ptr [rsp + 0x40]
a_133017:
    push rax
a_133018:
    mov eax, dword ptr [rsp + 0x40]
a_13301c:
    push rax
a_13301d:
    movzx eax, word ptr [rsp + 0x40]
a_133022:
    push rax
a_133023:
    push r9
a_133025:
    mov r9, r8
a_133028:
    mov r8, rcx
a_13302b:
    mov rcx, rdx
a_13302e:
    lea rdx, [rip - 0x718d]
a_133035:
    call a_132683
a_13303a:
    add rsp, 0x48
a_13303e:
    ret
