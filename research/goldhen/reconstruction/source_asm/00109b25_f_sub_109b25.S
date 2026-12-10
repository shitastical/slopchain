/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_109b25, "ax"
    .globl f_sub_109b25
f_sub_109b25:
    .globl a_109b25
a_109b25:
    endbr64
a_109b29:
    movabs rdx, 0x2e0420000001c0
a_109b33:
    movabs rcx, 0x97e000009520
a_109b3d:
    movabs rsi, 0x2bd4c0000096e0
a_109b47:
    mov qword ptr [rdi], rdx
a_109b4a:
    mov qword ptr [rdi + 8], rcx
a_109b4e:
    movabs rdx, 0x3942e0001fa180
a_109b58:
    mov qword ptr [rdi + 0x10], rsi
a_109b5c:
    movabs rcx, 0x36ab7000465a20
a_109b66:
    movabs rsi, 0x4c6c000140290
a_109b70:
    mov rax, rdi
a_109b73:
    mov qword ptr [rdi + 0x18], rdx
a_109b77:
    movabs rdx, 0x2f70f0003a1db0
a_109b81:
    mov qword ptr [rdi + 0x20], rcx
a_109b85:
    movabs rcx, 0x2f7140002f7730
a_109b8f:
    mov qword ptr [rdi + 0x28], rsi
a_109b93:
    movabs rdi, 0xa3a00000a3840
a_109b9d:
    movabs rsi, 0x2fbf50002f9bf0
a_109ba7:
    mov qword ptr [rax + 0x30], rdi
a_109bab:
    mov qword ptr [rax + 0x38], rdx
a_109baf:
    movabs rdi, 0x2f82f0002fa1b0
a_109bb9:
    mov qword ptr [rax + 0x40], rcx
a_109bbd:
    movabs rdx, 0x2f7010002f6fa0
a_109bc7:
    mov qword ptr [rax + 0x48], rsi
a_109bcb:
    movabs rcx, 0x1e002000365fe0
a_109bd5:
    movabs rsi, 0x224150001e00e0
a_109bdf:
    mov qword ptr [rax + 0x50], rdi
a_109be3:
    mov qword ptr [rax + 0x58], rdx
a_109be7:
    movabs rdi, 0x2bdb600021cc90
a_109bf1:
    mov qword ptr [rax + 0x60], rcx
a_109bf5:
    movabs rdx, 0x3c6350002bd5c0
a_109bff:
    mov qword ptr [rax + 0x68], rsi
a_109c03:
    movabs rcx, 0x2e0720003a8290
a_109c0d:
    movabs rsi, 0xf0060002e0660
a_109c17:
    mov qword ptr [rax + 0x70], rdi
a_109c1b:
    mov qword ptr [rax + 0x78], rdx
a_109c1f:
    movabs rdi, 0x626720001f8d80
a_109c29:
    mov qword ptr [rax + 0x80], rcx
a_109c30:
    movabs rdx, 0x340e700021bc40
a_109c3a:
    mov qword ptr [rax + 0x88], rsi
a_109c41:
    movabs rcx, 0x62b070003410a0
a_109c4b:
    movabs rsi, 0x62ac400062b3b0
a_109c55:
    mov qword ptr [rax + 0x90], rdi
a_109c5c:
    mov qword ptr [rax + 0x98], rdx
a_109c63:
    movabs rdi, 0x6247800061bfe0
a_109c6d:
    mov qword ptr [rax + 0xa0], rcx
a_109c74:
    movabs rdx, 0x63f9600063d050
a_109c7e:
    mov qword ptr [rax + 0xa8], rsi
a_109c85:
    movabs rcx, 0x63dbe00063c810
a_109c8f:
    movabs rsi, 0x3b2dc00062f9a0
a_109c99:
    mov qword ptr [rax + 0xb0], rdi
a_109ca0:
    mov qword ptr [rax + 0xb8], rdx
a_109ca7:
    movabs rdi, 0x1d4620001d38b0
a_109cb1:
    mov qword ptr [rax + 0xc0], rcx
a_109cb8:
    movabs rdx, 0x1d4100001d4510
a_109cc2:
    mov qword ptr [rax + 0xc8], rsi
a_109cc9:
    movabs rcx, 0x22d1f300046f9d0
a_109cd3:
    movabs rsi, 0x6382f0001da020
a_109cdd:
    mov qword ptr [rax + 0xd0], rdi
a_109ce4:
    mov qword ptr [rax + 0xd8], rdx
a_109ceb:
    movabs rdi, 0x1520d0001a47f40
a_109cf5:
    mov qword ptr [rax + 0xe0], rcx
a_109cfc:
    movabs rdx, 0x111fa18022d1d50
a_109d06:
    mov qword ptr [rax + 0xe8], rsi
a_109d0d:
    movabs rcx, 0x1b2853802136e90
a_109d17:
    movabs rsi, 0x26542c001102b70
a_109d21:
    mov qword ptr [rax + 0xf0], rdi
a_109d28:
    mov qword ptr [rax + 0xf8], rdx
a_109d2f:
    movabs rdi, 0x21d278c0153d6c8
a_109d39:
    mov qword ptr [rax + 0x100], rcx
a_109d40:
    movabs rdx, 0x264735000047b31
a_109d4a:
    mov qword ptr [rax + 0x108], rsi
a_109d51:
    movabs rcx, 0x26680400265c080
a_109d5b:
    movabs rsi, 0x266c00002668050
a_109d65:
    mov qword ptr [rax + 0x110], rdi
a_109d6c:
    mov qword ptr [rax + 0x118], rdx
a_109d73:
    mov qword ptr [rax + 0x120], rcx
a_109d7a:
    mov qword ptr [rax + 0x128], rsi
a_109d81:
    mov dword ptr [rax + 0x130], 0x266c808
a_109d8b:
    ret
