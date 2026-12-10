/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10ccad, "ax"
    .globl f_sub_10ccad
f_sub_10ccad:
    .globl a_10ccad
a_10ccad:
    endbr64
a_10ccb1:
    movabs rdx, 0x123280000001c0
a_10ccbb:
    movabs rcx, 0xdad00000d7a0
a_10ccc5:
    movabs rsi, 0x3c15b00000d9a0
a_10cccf:
    mov qword ptr [rdi], rdx
a_10ccd2:
    mov qword ptr [rdi + 8], rcx
a_10ccd6:
    movabs rdx, 0x207e40001687d0
a_10cce0:
    mov qword ptr [rdi + 0x10], rsi
a_10cce4:
    movabs rcx, 0x2433e000250730
a_10ccee:
    movabs rsi, 0x4a6fb00022a080
a_10ccf8:
    mov rax, rdi
a_10ccfb:
    mov qword ptr [rdi + 0x18], rdx
a_10ccff:
    movabs rdx, 0x44cd4000206d50
a_10cd09:
    mov qword ptr [rdi + 0x20], rcx
a_10cd0d:
    movabs rcx, 0x44cd900044d330
a_10cd17:
    mov qword ptr [rdi + 0x28], rsi
a_10cd1b:
    movabs rdi, 0x42880000426c0
a_10cd25:
    movabs rsi, 0x451bf00044f8a0
a_10cd2f:
    mov qword ptr [rax + 0x30], rdi
a_10cd33:
    mov qword ptr [rax + 0x38], rdx
a_10cd37:
    movabs rdi, 0x44def00044fe60
a_10cd41:
    mov qword ptr [rax + 0x40], rcx
a_10cd45:
    movabs rdx, 0x44cc600044cbf0
a_10cd4f:
    mov qword ptr [rax + 0x48], rsi
a_10cd53:
    movabs rcx, 0x36b6e00010ee10
a_10cd5d:
    movabs rsi, 0x402e800036b7d0
a_10cd67:
    mov qword ptr [rax + 0x50], rdi
a_10cd6b:
    mov qword ptr [rax + 0x58], rdx
a_10cd6f:
    movabs rdi, 0x3c1c50004817f0
a_10cd79:
    mov qword ptr [rax + 0x60], rcx
a_10cd7d:
    movabs rdx, 0x39b6e0003c16b0
a_10cd87:
    mov qword ptr [rax + 0x68], rsi
a_10cd8b:
    movabs rcx, 0x12359000329010
a_10cd95:
    movabs rsi, 0x35410001234c0
a_10cd9f:
    mov qword ptr [rax + 0x70], rdi
a_10cda3:
    mov qword ptr [rax + 0x78], rdx
a_10cda7:
    movabs rdi, 0x64152000335b70
a_10cdb1:
    mov qword ptr [rax + 0x80], rcx
a_10cdb8:
    movabs rdx, 0x3c0320001d6050
a_10cdc2:
    mov qword ptr [rax + 0x88], rsi
a_10cdc9:
    movabs rcx, 0x649800003c0550
a_10cdd3:
    movabs rsi, 0x6493d000649b80
a_10cddd:
    mov qword ptr [rax + 0x90], rdi
a_10cde4:
    mov qword ptr [rax + 0x98], rdx
a_10cdeb:
    movabs rdi, 0x646e0000637ae0
a_10cdf5:
    mov qword ptr [rax + 0xa0], rcx
a_10cdfc:
    movabs rdx, 0x6602600065e010
a_10ce06:
    mov qword ptr [rax + 0xa8], rsi
a_10ce0d:
    movabs rcx, 0x65e4900065d7a0
a_10ce17:
    movabs rsi, 0x233c700064cc20
a_10ce21:
    mov qword ptr [rax + 0xb0], rdi
a_10ce28:
    mov qword ptr [rax + 0xb8], rdx
a_10ce2f:
    movabs rdi, 0x8ae200008a0a0
a_10ce39:
    mov qword ptr [rax + 0xc0], rcx
a_10ce40:
    movabs rdx, 0x8a8f00008ad10
a_10ce4a:
    mov qword ptr [rax + 0xc8], rsi
a_10ce51:
    movabs rcx, 0x22c0cd8003f8710
a_10ce5b:
    movabs rsi, 0x654c4000469b40
a_10ce65:
    mov qword ptr [rax + 0xd0], rdi
a_10ce6c:
    mov qword ptr [rax + 0xd8], rdx
a_10ce73:
    movabs rdi, 0x1540eb001a6eb18
a_10ce7d:
    mov qword ptr [rax + 0xe0], rcx
a_10ce84:
    movabs rdx, 0x113e5180220dfc0
a_10ce8e:
    mov qword ptr [rax + 0xe8], rsi
a_10ce95:
    movabs rcx, 0x22bbe8002300320
a_10ce9f:
    movabs rsi, 0x2678cc00111e000
a_10cea9:
    mov qword ptr [rax + 0xf0], rdi
a_10ceb0:
    mov qword ptr [rax + 0xf8], rdx
a_10ceb7:
    movabs rdi, 0x220c0cc0156a588
a_10cec1:
    mov qword ptr [rax + 0x100], rcx
a_10cec8:
    movabs rdx, 0x266ac680009d11d
a_10ced2:
    mov qword ptr [rax + 0x108], rsi
a_10ced9:
    movabs rcx, 0x269457002679040
a_10cee3:
    movabs rsi, 0x269800002694580
a_10ceed:
    mov qword ptr [rax + 0x110], rdi
a_10cef4:
    mov qword ptr [rax + 0x118], rdx
a_10cefb:
    mov qword ptr [rax + 0x120], rcx
a_10cf02:
    mov qword ptr [rax + 0x128], rsi
a_10cf09:
    mov dword ptr [rax + 0x130], 0x2698808
a_10cf13:
    ret
