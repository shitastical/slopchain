/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_107c13, "ax"
    .globl f_sub_107c13
f_sub_107c13:
    .globl a_107c13
a_107c13:
    endbr64
a_107c17:
    movabs rdx, 0x450e80000001c0
a_107c21:
    movabs rcx, 0x36e3e00036e120
a_107c2b:
    movabs rsi, 0xd73700036e2e0
a_107c35:
    mov qword ptr [rdi], rdx
a_107c38:
    mov qword ptr [rdi + 8], rcx
a_107c3c:
    movabs rdx, 0x2a0200000d090
a_107c46:
    mov qword ptr [rdi + 0x10], rsi
a_107c4a:
    movabs rcx, 0x160da000428960
a_107c54:
    movabs rsi, 0x3384e0003fd7c0
a_107c5e:
    mov rax, rdi
a_107c61:
    mov qword ptr [rdi + 0x18], rdx
a_107c65:
    movabs rdx, 0x4762d00045d6d0
a_107c6f:
    mov qword ptr [rdi + 0x20], rcx
a_107c73:
    movabs rcx, 0x47632000476910
a_107c7d:
    mov qword ptr [rdi + 0x28], rsi
a_107c81:
    movabs rdi, 0x97960000977a0
a_107c8b:
    movabs rsi, 0x47b11000478dd0
a_107c95:
    mov qword ptr [rax + 0x30], rdi
a_107c99:
    mov qword ptr [rax + 0x38], rdx
a_107c9d:
    movabs rdi, 0x4774d000479390
a_107ca7:
    mov qword ptr [rax + 0x40], rcx
a_107cab:
    movabs rdx, 0x4761f000476180
a_107cb5:
    mov qword ptr [rax + 0x48], rsi
a_107cb9:
    movabs rcx, 0x300a80004244a0
a_107cc3:
    movabs rsi, 0xed02000300b40
a_107ccd:
    mov qword ptr [rax + 0x50], rdi
a_107cd1:
    mov qword ptr [rax + 0x58], rdx
a_107cd5:
    movabs rdi, 0xd7a10002fdb20
a_107cdf:
    mov qword ptr [rax + 0x60], rcx
a_107ce3:
    movabs rdx, 0x1ddda0000d7470
a_107ced:
    mov qword ptr [rax + 0x68], rsi
a_107cf1:
    movabs rcx, 0x45118000465e10
a_107cfb:
    movabs rsi, 0x1d4950004510c0
a_107d05:
    mov qword ptr [rax + 0x70], rdi
a_107d09:
    mov qword ptr [rax + 0x78], rdx
a_107d0d:
    movabs rdi, 0x622f5000441bb0
a_107d17:
    mov qword ptr [rax + 0x80], rcx
a_107d1e:
    movabs rdx, 0x33ee6000350360
a_107d28:
    mov qword ptr [rax + 0x88], rsi
a_107d2f:
    movabs rcx, 0x6256700033f090
a_107d39:
    movabs rsi, 0x625240006259b0
a_107d43:
    mov qword ptr [rax + 0x90], rdi
a_107d4a:
    mov qword ptr [rax + 0x98], rdx
a_107d51:
    movabs rdi, 0x6229100061b3c0
a_107d5b:
    mov qword ptr [rax + 0xa0], rcx
a_107d62:
    movabs rdx, 0x63dc3000644430
a_107d6c:
    mov qword ptr [rax + 0xa8], rsi
a_107d73:
    movabs rcx, 0x63beb000643bf0
a_107d7d:
    movabs rsi, 0x1f452000630550
a_107d87:
    mov qword ptr [rax + 0xb0], rdi
a_107d8e:
    mov qword ptr [rax + 0xb8], rdx
a_107d95:
    movabs rdi, 0x3ac200003ab490
a_107d9f:
    mov qword ptr [rax + 0xc0], rcx
a_107da6:
    movabs rdx, 0x3abce0003ac0f0
a_107db0:
    mov qword ptr [rax + 0xc8], rsi
a_107db7:
    movabs rcx, 0x1b240580000aaf0
a_107dc1:
    movabs rsi, 0x63765000489a30
a_107dcb:
    mov qword ptr [rax + 0xd0], rdi
a_107dd2:
    mov qword ptr [rax + 0xd8], rdx
a_107dd9:
    movabs rdi, 0x1a5fe3001a3bca0
a_107de3:
    mov qword ptr [rax + 0xe0], rcx
a_107dea:
    movabs rdx, 0x111b910022a9250
a_107df4:
    mov qword ptr [rax + 0xe8], rsi
a_107dfb:
    movabs rcx, 0x2269f3001bf81f0
a_107e05:
    movabs rsi, 0x26796c0011029c0
a_107e0f:
    mov qword ptr [rax + 0xf0], rdi
a_107e16:
    mov qword ptr [rax + 0xf8], rdx
a_107e1d:
    movabs rdi, 0x1c6c85c01541e78
a_107e27:
    mov qword ptr [rax + 0x100], rcx
a_107e2e:
    movabs rdx, 0x2646ca800050ded
a_107e38:
    mov qword ptr [rax + 0x108], rsi
a_107e3f:
    movabs rcx, 0x26608580265c310
a_107e49:
    movabs rsi, 0x266400002660868
a_107e53:
    mov qword ptr [rax + 0x110], rdi
a_107e5a:
    mov qword ptr [rax + 0x118], rdx
a_107e61:
    mov qword ptr [rax + 0x120], rcx
a_107e68:
    mov qword ptr [rax + 0x128], rsi
a_107e6f:
    mov dword ptr [rax + 0x130], 0x2664808
a_107e79:
    ret
