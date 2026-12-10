/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10c075, "ax"
    .globl f_sub_10c075
f_sub_10c075:
    .globl a_10c075
a_10c075:
    endbr64
a_10c079:
    movabs rdx, 0x2e0b20000001c0
a_10c083:
    movabs rcx, 0x97e000009520
a_10c08d:
    movabs rsi, 0x2bdb50000096e0
a_10c097:
    mov qword ptr [rdi], rdx
a_10c09a:
    mov qword ptr [rdi + 8], rcx
a_10c09e:
    movabs rdx, 0x3950f0001fa900
a_10c0a8:
    mov qword ptr [rdi + 0x10], rsi
a_10c0ac:
    movabs rcx, 0x36b91000466920
a_10c0b6:
    movabs rsi, 0x4c6c0001405a0
a_10c0c0:
    mov rax, rdi
a_10c0c3:
    mov qword ptr [rdi + 0x18], rdx
a_10c0c7:
    movabs rdx, 0x2f7e80003a2bc0
a_10c0d1:
    mov qword ptr [rdi + 0x20], rcx
a_10c0d5:
    movabs rcx, 0x2f7ed0002f84c0
a_10c0df:
    mov qword ptr [rdi + 0x28], rsi
a_10c0e3:
    movabs rdi, 0xa3a00000a3840
a_10c0ed:
    movabs rsi, 0x2fcce0002fa980
a_10c0f7:
    mov qword ptr [rax + 0x30], rdi
a_10c0fb:
    mov qword ptr [rax + 0x38], rdx
a_10c0ff:
    movabs rdi, 0x2f9080002faf40
a_10c109:
    mov qword ptr [rax + 0x40], rcx
a_10c10d:
    movabs rdx, 0x2f7da0002f7d30
a_10c117:
    mov qword ptr [rax + 0x48], rsi
a_10c11b:
    movabs rcx, 0x1e062000366d80
a_10c125:
    movabs rsi, 0x224920001e06e0
a_10c12f:
    mov qword ptr [rax + 0x50], rdi
a_10c133:
    mov qword ptr [rax + 0x58], rdx
a_10c137:
    movabs rdi, 0x2be1f00021d420
a_10c141:
    mov qword ptr [rax + 0x60], rcx
a_10c145:
    movabs rdx, 0x3c7240002bdc50
a_10c14f:
    mov qword ptr [rax + 0x68], rsi
a_10c153:
    movabs rcx, 0x2e0e20003a9120
a_10c15d:
    movabs rsi, 0xf0070002e0d60
a_10c167:
    mov qword ptr [rax + 0x70], rdi
a_10c16b:
    mov qword ptr [rax + 0x78], rdx
a_10c16f:
    movabs rdi, 0x6276f0001f9500
a_10c179:
    mov qword ptr [rax + 0x80], rcx
a_10c180:
    movabs rdx, 0x341c100021c3d0
a_10c18a:
    mov qword ptr [rax + 0x88], rsi
a_10c191:
    movabs rcx, 0x62c04000341e40
a_10c19b:
    movabs rsi, 0x62bc100062c380
a_10c1a5:
    mov qword ptr [rax + 0x90], rdi
a_10c1ac:
    mov qword ptr [rax + 0x98], rdx
a_10c1b3:
    movabs rdi, 0x6257500061cfb0
a_10c1bd:
    mov qword ptr [rax + 0xa0], rcx
a_10c1c4:
    movabs rdx, 0x6409300063e020
a_10c1ce:
    mov qword ptr [rax + 0xa8], rsi
a_10c1d5:
    movabs rcx, 0x63ebb00063d7e0
a_10c1df:
    movabs rsi, 0x3b3c5000630970
a_10c1e9:
    mov qword ptr [rax + 0xb0], rdi
a_10c1f0:
    mov qword ptr [rax + 0xb8], rdx
a_10c1f7:
    movabs rdi, 0x1d4c20001d3eb0
a_10c201:
    mov qword ptr [rax + 0xc0], rcx
a_10c208:
    movabs rdx, 0x1d4700001d4b10
a_10c212:
    mov qword ptr [rax + 0xc8], rsi
a_10c219:
    movabs rcx, 0x22d1f30004708d0
a_10c223:
    movabs rsi, 0x6392c0001da620
a_10c22d:
    mov qword ptr [rax + 0xd0], rdi
a_10c234:
    mov qword ptr [rax + 0xd8], rdx
a_10c23b:
    movabs rdi, 0x1520d0001a47f90
a_10c245:
    mov qword ptr [rax + 0xe0], rcx
a_10c24c:
    movabs rdx, 0x111fa18022d1d50
a_10c256:
    mov qword ptr [rax + 0xe8], rsi
a_10c25d:
    movabs rcx, 0x1b2853802136e90
a_10c267:
    movabs rsi, 0x26542c001102b70
a_10c271:
    mov qword ptr [rax + 0xf0], rdi
a_10c278:
    mov qword ptr [rax + 0xf8], rdx
a_10c27f:
    movabs rdi, 0x21d279c0153d6c8
a_10c289:
    mov qword ptr [rax + 0x100], rcx
a_10c290:
    movabs rdx, 0x26473500004dce6
a_10c29a:
    mov qword ptr [rax + 0x108], rsi
a_10c2a1:
    movabs rcx, 0x26680400265c080
a_10c2ab:
    movabs rsi, 0x266c00002668050
a_10c2b5:
    mov qword ptr [rax + 0x110], rdi
a_10c2bc:
    mov qword ptr [rax + 0x118], rdx
a_10c2c3:
    mov qword ptr [rax + 0x120], rcx
a_10c2ca:
    mov qword ptr [rax + 0x128], rsi
a_10c2d1:
    mov dword ptr [rax + 0x130], 0x266c808
a_10c2db:
    ret
