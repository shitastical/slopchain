/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10d2cd, "ax"
    .globl f_sub_10d2cd
f_sub_10d2cd:
    .globl a_10d2cd
a_10d2cd:
    endbr64
a_10d2d1:
    movabs rdx, 0x123280000001c0
a_10d2db:
    movabs rcx, 0xdad00000d7a0
a_10d2e5:
    movabs rsi, 0x3c15b00000d9a0
a_10d2ef:
    mov qword ptr [rdi], rdx
a_10d2f2:
    mov qword ptr [rdi + 8], rcx
a_10d2f6:
    movabs rdx, 0x207e40001687d0
a_10d300:
    mov qword ptr [rdi + 0x10], rsi
a_10d304:
    movabs rcx, 0x2433e000250730
a_10d30e:
    movabs rsi, 0x4a6fb00022a080
a_10d318:
    mov rax, rdi
a_10d31b:
    mov qword ptr [rdi + 0x18], rdx
a_10d31f:
    movabs rdx, 0x44cd4000206d50
a_10d329:
    mov qword ptr [rdi + 0x20], rcx
a_10d32d:
    movabs rcx, 0x44cd900044d330
a_10d337:
    mov qword ptr [rdi + 0x28], rsi
a_10d33b:
    movabs rdi, 0x42880000426c0
a_10d345:
    movabs rsi, 0x451bf00044f8a0
a_10d34f:
    mov qword ptr [rax + 0x30], rdi
a_10d353:
    mov qword ptr [rax + 0x38], rdx
a_10d357:
    movabs rdi, 0x44def00044fe60
a_10d361:
    mov qword ptr [rax + 0x40], rcx
a_10d365:
    movabs rdx, 0x44cc600044cbf0
a_10d36f:
    mov qword ptr [rax + 0x48], rsi
a_10d373:
    movabs rcx, 0x36b6e00010ee10
a_10d37d:
    movabs rsi, 0x402e800036b7d0
a_10d387:
    mov qword ptr [rax + 0x50], rdi
a_10d38b:
    mov qword ptr [rax + 0x58], rdx
a_10d38f:
    movabs rdi, 0x3c1c50004817f0
a_10d399:
    mov qword ptr [rax + 0x60], rcx
a_10d39d:
    movabs rdx, 0x39b6e0003c16b0
a_10d3a7:
    mov qword ptr [rax + 0x68], rsi
a_10d3ab:
    movabs rcx, 0x12359000329010
a_10d3b5:
    movabs rsi, 0x35410001234c0
a_10d3bf:
    mov qword ptr [rax + 0x70], rdi
a_10d3c3:
    mov qword ptr [rax + 0x78], rdx
a_10d3c7:
    movabs rdi, 0x64152000335b70
a_10d3d1:
    mov qword ptr [rax + 0x80], rcx
a_10d3d8:
    movabs rdx, 0x3c0320001d6050
a_10d3e2:
    mov qword ptr [rax + 0x88], rsi
a_10d3e9:
    movabs rcx, 0x649800003c0550
a_10d3f3:
    movabs rsi, 0x6493d000649b80
a_10d3fd:
    mov qword ptr [rax + 0x90], rdi
a_10d404:
    mov qword ptr [rax + 0x98], rdx
a_10d40b:
    movabs rdi, 0x646e0000637ae0
a_10d415:
    mov qword ptr [rax + 0xa0], rcx
a_10d41c:
    movabs rdx, 0x6602600065e010
a_10d426:
    mov qword ptr [rax + 0xa8], rsi
a_10d42d:
    movabs rcx, 0x65e4900065d7a0
a_10d437:
    movabs rsi, 0x233c700064cc20
a_10d441:
    mov qword ptr [rax + 0xb0], rdi
a_10d448:
    mov qword ptr [rax + 0xb8], rdx
a_10d44f:
    movabs rdi, 0x8ae200008a0a0
a_10d459:
    mov qword ptr [rax + 0xc0], rcx
a_10d460:
    movabs rdx, 0x8a8f00008ad10
a_10d46a:
    mov qword ptr [rax + 0xc8], rsi
a_10d471:
    movabs rcx, 0x22c0cd8003f8710
a_10d47b:
    movabs rsi, 0x654c4000469b40
a_10d485:
    mov qword ptr [rax + 0xd0], rdi
a_10d48c:
    mov qword ptr [rax + 0xd8], rdx
a_10d493:
    movabs rdi, 0x1540eb001a6eb18
a_10d49d:
    mov qword ptr [rax + 0xe0], rcx
a_10d4a4:
    movabs rdx, 0x113e5180220dfc0
a_10d4ae:
    mov qword ptr [rax + 0xe8], rsi
a_10d4b5:
    movabs rcx, 0x22bbe8002300320
a_10d4bf:
    movabs rsi, 0x2678cc00111e000
a_10d4c9:
    mov qword ptr [rax + 0xf0], rdi
a_10d4d0:
    mov qword ptr [rax + 0xf8], rdx
a_10d4d7:
    movabs rdi, 0x220c0cc0156a588
a_10d4e1:
    mov qword ptr [rax + 0x100], rcx
a_10d4e8:
    movabs rdx, 0x266ac680009d11d
a_10d4f2:
    mov qword ptr [rax + 0x108], rsi
a_10d4f9:
    movabs rcx, 0x269457002679040
a_10d503:
    movabs rsi, 0x269800002694580
a_10d50d:
    mov qword ptr [rax + 0x110], rdi
a_10d514:
    mov qword ptr [rax + 0x118], rdx
a_10d51b:
    mov qword ptr [rax + 0x120], rcx
a_10d522:
    mov qword ptr [rax + 0x128], rsi
a_10d529:
    mov dword ptr [rax + 0x130], 0x2698808
a_10d533:
    ret
