/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_111d3b, "ax"
    .globl f_sub_111d3b
f_sub_111d3b:
    .globl a_111d3b
a_111d3b:
    endbr64
a_111d3f:
    movabs rdx, 0xb79e0000001c0
a_111d49:
    movabs rcx, 0x301a70003017b0
a_111d53:
    movabs rsi, 0x27113000301970
a_111d5d:
    mov qword ptr [rdi], rdx
a_111d60:
    mov qword ptr [rdi + 8], rcx
a_111d64:
    movabs rdx, 0x271aa000149670
a_111d6e:
    mov qword ptr [rdi + 0x10], rsi
a_111d72:
    movabs rcx, 0x30f0f00037a070
a_111d7c:
    movabs rsi, 0x1ed62000451da0
a_111d86:
    mov rax, rdi
a_111d89:
    mov qword ptr [rdi + 0x18], rdx
a_111d8d:
    movabs rdx, 0x7bb800029a000
a_111d97:
    mov qword ptr [rdi + 0x20], rcx
a_111d9b:
    movabs rcx, 0x7bbd00007c1c0
a_111da5:
    mov qword ptr [rdi + 0x28], rsi
a_111da9:
    movabs rdi, 0x43c6f00043c530
a_111db3:
    movabs rsi, 0x809c00007e680
a_111dbd:
    mov qword ptr [rax + 0x30], rdi
a_111dc1:
    mov qword ptr [rax + 0x38], rdx
a_111dc5:
    movabs rdi, 0x7cd800007ec40
a_111dcf:
    mov qword ptr [rax + 0x40], rcx
a_111dd3:
    movabs rdx, 0x7baa00007ba30
a_111ddd:
    mov qword ptr [rax + 0x48], rsi
a_111de1:
    movabs rcx, 0x2193a00041ca70
a_111deb:
    movabs rsi, 0xf832000219460
a_111df5:
    mov qword ptr [rax + 0x50], rdi
a_111df9:
    mov qword ptr [rax + 0x58], rdx
a_111dfd:
    movabs rdi, 0x2717d0004859b0
a_111e07:
    mov qword ptr [rax + 0x60], rcx
a_111e0b:
    movabs rdx, 0x12470000271230
a_111e15:
    mov qword ptr [rax + 0x68], rsi
a_111e19:
    movabs rcx, 0xb7ce00041c2f0
a_111e23:
    movabs rsi, 0x39fd30000b7c20
a_111e2d:
    mov qword ptr [rax + 0x70], rdi
a_111e31:
    mov qword ptr [rax + 0x78], rdx
a_111e35:
    movabs rdi, 0x62329000442f80
a_111e3f:
    mov qword ptr [rax + 0x80], rcx
a_111e46:
    movabs rdx, 0x1ff000004607b0
a_111e50:
    mov qword ptr [rax + 0x88], rsi
a_111e57:
    movabs rcx, 0x61d650001ff230
a_111e61:
    movabs rsi, 0x61d2200061d990
a_111e6b:
    mov qword ptr [rax + 0x90], rdi
a_111e72:
    mov qword ptr [rax + 0x98], rdx
a_111e79:
    movabs rdi, 0x6229300061ae90
a_111e83:
    mov qword ptr [rax + 0xa0], rcx
a_111e8a:
    movabs rdx, 0x63fc20006421a0
a_111e94:
    mov qword ptr [rax + 0xa8], rsi
a_111e9b:
    movabs rcx, 0x63dea000641960
a_111ea5:
    movabs rsi, 0x8bcd00062ec00
a_111eaf:
    mov qword ptr [rax + 0xb0], rdi
a_111eb6:
    mov qword ptr [rax + 0xb8], rdx
a_111ebd:
    movabs rdi, 0x97750000969e0
a_111ec7:
    mov qword ptr [rax + 0xc0], rcx
a_111ece:
    movabs rdx, 0x9723000097640
a_111ed8:
    mov qword ptr [rax + 0xc8], rsi
a_111edf:
    movabs rcx, 0x21ed128002d6b30
a_111ee9:
    movabs rsi, 0x6371200016cf40
a_111ef3:
    mov qword ptr [rax + 0xd0], rdi
a_111efa:
    mov qword ptr [rax + 0xd8], rdx
a_111f01:
    movabs rdi, 0x155e1e001527f60
a_111f0b:
    mov qword ptr [rax + 0xe0], rcx
a_111f12:
    movabs rdx, 0x111b84002264d48
a_111f1c:
    mov qword ptr [rax + 0xe8], rsi
a_111f23:
    movabs rcx, 0x1b906e0021ebf20
a_111f2d:
    movabs rsi, 0x26501c0010fc310
a_111f37:
    mov qword ptr [rax + 0xf0], rdi
a_111f3e:
    mov qword ptr [rax + 0xf8], rdx
a_111f45:
    movabs rdi, 0x1b4cbec01575df8
a_111f4f:
    mov qword ptr [rax + 0x100], rcx
a_111f56:
    movabs rdx, 0x2642ca80005325b
a_111f60:
    mov qword ptr [rax + 0x108], rsi
a_111f67:
    movabs rcx, 0x264423802649b40
a_111f71:
    movabs rsi, 0x264800002644248
a_111f7b:
    mov qword ptr [rax + 0x110], rdi
a_111f82:
    mov qword ptr [rax + 0x118], rdx
a_111f89:
    mov qword ptr [rax + 0x120], rcx
a_111f90:
    mov qword ptr [rax + 0x128], rsi
a_111f97:
    mov dword ptr [rax + 0x130], 0x2648808
a_111fa1:
    ret
