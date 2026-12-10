/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1129b1, "ax"
    .globl f_sub_1129b1
f_sub_1129b1:
    .globl a_1129b1
a_1129b1:
    endbr64
a_1129b5:
    movabs rdx, 0x205470000001c0
a_1129bf:
    movabs rcx, 0x29d5f00029d330
a_1129c9:
    movabs rsi, 0x201cc00029d4f0
a_1129d3:
    mov qword ptr [rdi], rdx
a_1129d6:
    mov qword ptr [rdi + 8], rcx
a_1129da:
    movabs rdx, 0x47cb80000c1720
a_1129e4:
    mov qword ptr [rdi + 0x10], rsi
a_1129e8:
    movabs rcx, 0x3f1980001889d0
a_1129f2:
    movabs rsi, 0x1ec43000062120
a_1129fc:
    mov rax, rdi
a_1129ff:
    mov qword ptr [rdi + 0x18], rdx
a_112a03:
    movabs rdx, 0x191d3000331df0
a_112a0d:
    mov qword ptr [rdi + 0x20], rcx
a_112a11:
    movabs rcx, 0x191d8000192370
a_112a1b:
    mov qword ptr [rdi + 0x28], rsi
a_112a1f:
    movabs rdi, 0x42bd000042bb40
a_112a29:
    movabs rsi, 0x196b7000194830
a_112a33:
    mov qword ptr [rax + 0x30], rdi
a_112a37:
    mov qword ptr [rax + 0x38], rdx
a_112a3b:
    movabs rdi, 0x192f3000194df0
a_112a45:
    mov qword ptr [rax + 0x40], rcx
a_112a49:
    movabs rdx, 0x191c5000191be0
a_112a53:
    mov qword ptr [rax + 0x48], rsi
a_112a57:
    movabs rcx, 0x2bdda000479620
a_112a61:
    movabs rsi, 0x285720002bde60
a_112a6b:
    mov qword ptr [rax + 0x50], rdi
a_112a6f:
    mov qword ptr [rax + 0x58], rdx
a_112a73:
    movabs rdi, 0x20236000248480
a_112a7d:
    mov qword ptr [rax + 0x60], rcx
a_112a81:
    movabs rdx, 0x1360b000201dc0
a_112a8b:
    mov qword ptr [rax + 0x68], rsi
a_112a8f:
    movabs rcx, 0x205770000b1850
a_112a99:
    movabs rsi, 0x463060002056b0
a_112aa3:
    mov qword ptr [rax + 0x70], rdi
a_112aa7:
    mov qword ptr [rax + 0x78], rdx
a_112aab:
    movabs rdi, 0x61f6d00021b230
a_112ab5:
    mov qword ptr [rax + 0x80], rcx
a_112abc:
    movabs rdx, 0x3681a00005f060
a_112ac6:
    mov qword ptr [rax + 0x88], rsi
a_112acd:
    movabs rcx, 0x619df0003683d0
a_112ad7:
    movabs rsi, 0x6199c00061a130
a_112ae1:
    mov qword ptr [rax + 0x90], rdi
a_112ae8:
    mov qword ptr [rax + 0x98], rdx
a_112aef:
    movabs rdi, 0x61f3f000613c30
a_112af9:
    mov qword ptr [rax + 0xa0], rcx
a_112b00:
    movabs rdx, 0x635d200063b1b0
a_112b0a:
    mov qword ptr [rax + 0xa8], rsi
a_112b11:
    movabs rcx, 0x633fa00063a970
a_112b1b:
    movabs rsi, 0x32640006276e0
a_112b25:
    mov qword ptr [rax + 0xb0], rdi
a_112b2c:
    mov qword ptr [rax + 0xb8], rdx
a_112b33:
    movabs rdi, 0x455ba000454e30
a_112b3d:
    mov qword ptr [rax + 0xc0], rcx
a_112b44:
    movabs rdx, 0x45568000455a90
a_112b4e:
    mov qword ptr [rax + 0xc8], rsi
a_112b55:
    movabs rcx, 0x21458800014e430
a_112b5f:
    movabs rsi, 0x62fec000331850
a_112b69:
    mov qword ptr [rax + 0xd0], rdi
a_112b70:
    mov qword ptr [rax + 0xd8], rdx
a_112b77:
    movabs rdi, 0x1a4ecb001a50be0
a_112b81:
    mov qword ptr [rax + 0xe0], rcx
a_112b88:
    movabs rdx, 0x11137d002147830
a_112b92:
    mov qword ptr [rax + 0xe8], rsi
a_112b99:
    movabs rcx, 0x221d2a0021a6c30
a_112ba3:
    movabs rsi, 0x263aec0010f92f0
a_112bad:
    mov qword ptr [rax + 0xf0], rdi
a_112bb4:
    mov qword ptr [rax + 0xf8], rdx
a_112bbb:
    movabs rdi, 0x21baf4c01542948
a_112bc5:
    mov qword ptr [rax + 0x100], rcx
a_112bcc:
    movabs rdx, 0x263a6d000015a6d
a_112bd6:
    mov qword ptr [rax + 0x108], rsi
a_112bdd:
    movabs rcx, 0x2648b7802658650
a_112be7:
    movabs rsi, 0x264c00002648b88
a_112bf1:
    mov qword ptr [rax + 0x110], rdi
a_112bf8:
    mov qword ptr [rax + 0x118], rdx
a_112bff:
    mov qword ptr [rax + 0x120], rcx
a_112c06:
    mov qword ptr [rax + 0x128], rsi
a_112c0d:
    mov dword ptr [rax + 0x130], 0x264c808
a_112c17:
    ret
