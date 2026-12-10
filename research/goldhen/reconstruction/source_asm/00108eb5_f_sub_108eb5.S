/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_108eb5, "ax"
    .globl f_sub_108eb5
f_sub_108eb5:
    .globl a_108eb5
a_108eb5:
    endbr64
a_108eb9:
    movabs rdx, 0x2e01a0000001c0
a_108ec3:
    movabs rcx, 0x97e000009520
a_108ecd:
    movabs rsi, 0x2bd3a0000096e0
a_108ed7:
    mov qword ptr [rdi], rdx
a_108eda:
    mov qword ptr [rdi + 8], rcx
a_108ede:
    movabs rdx, 0x394060001fa060
a_108ee8:
    mov qword ptr [rdi + 0x10], rsi
a_108eec:
    movabs rcx, 0x36a8f0004657a0
a_108ef6:
    movabs rsi, 0x4c6c000140250
a_108f00:
    mov rax, rdi
a_108f03:
    mov qword ptr [rdi + 0x18], rdx
a_108f07:
    movabs rdx, 0x2f6e70003a1b30
a_108f11:
    mov qword ptr [rdi + 0x20], rcx
a_108f15:
    movabs rcx, 0x2f6ec0002f74b0
a_108f1f:
    mov qword ptr [rdi + 0x28], rsi
a_108f23:
    movabs rdi, 0xa3a00000a3840
a_108f2d:
    movabs rsi, 0x2fbcd0002f9970
a_108f37:
    mov qword ptr [rax + 0x30], rdi
a_108f3b:
    mov qword ptr [rax + 0x38], rdx
a_108f3f:
    movabs rdi, 0x2f8070002f9f30
a_108f49:
    mov qword ptr [rax + 0x40], rcx
a_108f4d:
    movabs rdx, 0x2f6d90002f6d20
a_108f57:
    mov qword ptr [rax + 0x48], rsi
a_108f5b:
    movabs rcx, 0x1dffe000365d60
a_108f65:
    movabs rsi, 0x224030001e00a0
a_108f6f:
    mov qword ptr [rax + 0x50], rdi
a_108f73:
    mov qword ptr [rax + 0x58], rdx
a_108f77:
    movabs rdi, 0x2bda400021cb70
a_108f81:
    mov qword ptr [rax + 0x60], rcx
a_108f85:
    movabs rdx, 0x3c60d0002bd4a0
a_108f8f:
    mov qword ptr [rax + 0x68], rsi
a_108f93:
    movabs rcx, 0x2e04a0003a8010
a_108f9d:
    movabs rsi, 0xf0060002e03e0
a_108fa7:
    mov qword ptr [rax + 0x70], rdi
a_108fab:
    mov qword ptr [rax + 0x78], rdx
a_108faf:
    movabs rdi, 0x6264a0001f8c60
a_108fb9:
    mov qword ptr [rax + 0x80], rcx
a_108fc0:
    movabs rdx, 0x340bf00021bb20
a_108fca:
    mov qword ptr [rax + 0x88], rsi
a_108fd1:
    movabs rcx, 0x62adf000340e20
a_108fdb:
    movabs rsi, 0x62a9c00062b130
a_108fe5:
    mov qword ptr [rax + 0x90], rdi
a_108fec:
    mov qword ptr [rax + 0x98], rdx
a_108ff3:
    movabs rdi, 0x6245000061bd60
a_108ffd:
    mov qword ptr [rax + 0xa0], rcx
a_109004:
    movabs rdx, 0x63f6800063cd70
a_10900e:
    mov qword ptr [rax + 0xa8], rsi
a_109015:
    movabs rcx, 0x63d9000063c530
a_10901f:
    movabs rsi, 0x3b2b400062f720
a_109029:
    mov qword ptr [rax + 0xb0], rdi
a_109030:
    mov qword ptr [rax + 0xb8], rdx
a_109037:
    movabs rdi, 0x1d45e0001d3870
a_109041:
    mov qword ptr [rax + 0xc0], rcx
a_109048:
    movabs rdx, 0x1d40c0001d44d0
a_109052:
    mov qword ptr [rax + 0xc8], rsi
a_109059:
    movabs rcx, 0x22d1f300046f750
a_109063:
    movabs rsi, 0x638070001d9fe0
a_10906d:
    mov qword ptr [rax + 0xd0], rdi
a_109074:
    mov qword ptr [rax + 0xd8], rdx
a_10907b:
    movabs rdi, 0x1520d0001a47f40
a_109085:
    mov qword ptr [rax + 0xe0], rcx
a_10908c:
    movabs rdx, 0x111fa18022d1d50
a_109096:
    mov qword ptr [rax + 0xe8], rsi
a_10909d:
    movabs rcx, 0x1b2853802136e90
a_1090a7:
    movabs rsi, 0x26542c001102b70
a_1090b1:
    mov qword ptr [rax + 0xf0], rdi
a_1090b8:
    mov qword ptr [rax + 0xf8], rdx
a_1090bf:
    movabs rdi, 0x21d278c0153d6c8
a_1090c9:
    mov qword ptr [rax + 0x100], rcx
a_1090d0:
    movabs rdx, 0x2647350000704d5
a_1090da:
    mov qword ptr [rax + 0x108], rsi
a_1090e1:
    movabs rcx, 0x26680400265c080
a_1090eb:
    movabs rsi, 0x266c00002668050
a_1090f5:
    mov qword ptr [rax + 0x110], rdi
a_1090fc:
    mov qword ptr [rax + 0x118], rdx
a_109103:
    mov qword ptr [rax + 0x120], rcx
a_10910a:
    mov qword ptr [rax + 0x128], rsi
a_109111:
    mov dword ptr [rax + 0x130], 0x266c808
a_10911b:
    ret
