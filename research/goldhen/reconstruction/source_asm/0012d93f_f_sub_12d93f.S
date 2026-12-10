/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12d93f, "ax"
    .globl f_sub_12d93f
f_sub_12d93f:
    .globl a_12d93f
a_12d93f:
    endbr64
a_12d943:
    test rdi, rdi
a_12d946:
    mov rax, rdx
a_12d949:
    .byte 0x75
    .byte (a_12d96d - . - 1) & 0xff
a_12d94b:
    test rdx, rdx
a_12d94e:
    .byte 0x74
    .byte (a_12d957 - . - 1) & 0xff
a_12d950:
    mov qword ptr [rdx], 0
a_12d957:
    test r8, r8
a_12d95a:
    mov eax, 0xfffffffe
a_12d95f:
    .byte 0x0f, 0x84
    .long a_12e31b - . - 4
a_12d965:
    mov qword ptr [r8], 0
a_12d96c:
    ret
a_12d96d:
    push r15
a_12d96f:
    push r14
a_12d971:
    push r13
a_12d973:
    push r12
a_12d975:
    push rbp
a_12d976:
    push rbx
a_12d977:
    sub rsp, 0x48
a_12d97b:
    xor ebp, ebp
a_12d97d:
    test rdx, rdx
a_12d980:
    mov qword ptr [rdi + 0x88], rsi
a_12d987:
    mov qword ptr [rdi + 0x98], rdx
a_12d98e:
    mov rbx, rdi
a_12d991:
    mov qword ptr [rdi + 0x90], rcx
a_12d998:
    mov r12, rsi
a_12d99b:
    mov qword ptr [rdi + 0xa0], r8
a_12d9a2:
    mov r14d, r9d
a_12d9a5:
    mov qword ptr [rdi + 0xb0], rsi
a_12d9ac:
    .byte 0x74
    .byte (a_12d9b1 - . - 1) & 0xff
a_12d9ae:
    mov rbp, qword ptr [rdx]
a_12d9b1:
    cmp qword ptr [rbx], 0
a_12d9b5:
    mov rdi, rcx
a_12d9b8:
    mov qword ptr [rbx + 0xb8], rbp
a_12d9bf:
    mov qword ptr [rbx + 0xc0], 0
a_12d9ca:
    mov dword ptr [rbx + 0xa8], r14d
a_12d9d1:
    setne sil
a_12d9d5:
    or rdi, r8
a_12d9d8:
    setne dl
a_12d9db:
    cmp sil, dl
a_12d9de:
    .byte 0x74
    .byte (a_12da1e - . - 1) & 0xff
a_12d9e0:
    cmp dword ptr [rbx + 0x84], 0
a_12d9e7:
    .byte 0x75
    .byte (a_12da1e - . - 1) & 0xff
a_12d9e9:
    cmp r14d, 4
a_12d9ed:
    mov edx, dword ptr [rbx + 0x80]
a_12d9f3:
    .byte 0x74
    .byte (a_12d9f9 - . - 1) & 0xff
a_12d9f5:
    test edx, edx
a_12d9f7:
    .byte 0x75
    .byte (a_12da1e - . - 1) & 0xff
a_12d9f9:
    test rax, rax
a_12d9fc:
    .byte 0x74
    .byte (a_12da09 - . - 1) & 0xff
a_12d9fe:
    cmp qword ptr [rax], 0
a_12da02:
    .byte 0x74
    .byte (a_12da09 - . - 1) & 0xff
a_12da04:
    test r12, r12
a_12da07:
    .byte 0x74
    .byte (a_12da23 - . - 1) & 0xff
a_12da09:
    test r8, r8
a_12da0c:
    .byte 0x74
    .byte (a_12da4a - . - 1) & 0xff
a_12da0e:
    cmp qword ptr [r8], 0
a_12da12:
    .byte 0x74
    .byte (a_12da4a - . - 1) & 0xff
a_12da14:
    test rcx, rcx
a_12da17:
    .byte 0x75
    .byte (a_12da4a - . - 1) & 0xff
a_12da19:
    .byte 0xe9
    .long a_12e2f7 - . - 4
a_12da1e:
    test rax, rax
a_12da21:
    .byte 0x74
    .byte (a_12da2a - . - 1) & 0xff
a_12da23:
    mov qword ptr [rax], 0
a_12da2a:
    test r8, r8
a_12da2d:
    .byte 0x74
    .byte (a_12da36 - . - 1) & 0xff
a_12da2f:
    mov qword ptr [r8], 0
a_12da36:
    mov dword ptr [rbx + 0x84], 0xfffffffe
a_12da40:
    mov eax, 0xfffffffe
a_12da45:
    .byte 0xe9
    .long a_12e30c - . - 4
a_12da4a:
    xor eax, eax
a_12da4c:
    cmp r14d, 4
a_12da50:
    sete al
a_12da53:
    or edx, eax
a_12da55:
    cmp dword ptr [rbx + 0x74], 0
a_12da59:
    mov dword ptr [rsp + 0x30], eax
a_12da5d:
    mov dword ptr [rbx + 0x80], edx
a_12da63:
    .byte 0x0f, 0x85
    .long a_12e2e7 - . - 4
a_12da69:
    cmp dword ptr [rbx + 0x78], 0
a_12da6d:
    .byte 0x0f, 0x85
    .long a_12e2e7 - . - 4
a_12da73:
    mov r13, r12
a_12da76:
    test rbp, rbp
a_12da79:
    .byte 0x0f, 0x84
    .long a_12e236 - . - 4
a_12da7f:
    mov edi, dword ptr [rbx + 0x28]
a_12da82:
    mov edx, dword ptr [rbx + 0x2c]
a_12da85:
    lea eax, [rdi + rdx]
a_12da88:
    cmp eax, 1
a_12da8b:
    .byte 0x0f, 0x86
    .long a_12dbf7 - . - 4
a_12da91:
    mov ecx, dword ptr [rbx + 0x24]
a_12da94:
    add ecx, edi
a_12da96:
    lea r8d, [rcx - 2]
a_12da9a:
    mov esi, ecx
a_12da9c:
    mov eax, r8d
a_12da9f:
    dec ecx
a_12daa1:
    and eax, 0x7fff
a_12daa6:
    and ecx, 0x7fff
a_12daac:
    movzx eax, byte ptr [rbx + rax + 0xc8]
a_12dab4:
    and esi, 0x7fff
a_12daba:
    movzx ecx, byte ptr [rbx + rcx + 0xc8]
a_12dac2:
    shl eax, 5
a_12dac5:
    xor eax, ecx
a_12dac7:
    mov ecx, 0x102
a_12dacc:
    sub ecx, edi
a_12dace:
    cmp rcx, rbp
a_12dad1:
    cmova rcx, rbp
a_12dad5:
    xor r9d, r9d
a_12dad8:
    test r13, r13
a_12dadb:
    .byte 0x74
    .byte (a_12dae2 - . - 1) & 0xff
a_12dadd:
    lea r9, [r13 + rcx]
a_12dae2:
    add edi, ecx
a_12dae4:
    sub rbp, rcx
a_12dae7:
    mov dword ptr [rbx + 0x28], edi
a_12daea:
    cmp r13, r9
a_12daed:
    .byte 0x0f, 0x84
    .long a_12dc03 - . - 4
a_12daf3:
    movzx ecx, byte ptr [r13]
a_12daf8:
    inc r13
a_12dafb:
    mov edi, esi
a_12dafd:
    cmp esi, 0x100
a_12db03:
    mov byte ptr [rbx + rdi + 0xc8], cl
a_12db0a:
    .byte 0x77
    .byte (a_12db19 - . - 1) & 0xff
a_12db0c:
    lea edi, [rsi + 0x8000]
a_12db12:
    mov byte ptr [rbx + rdi + 0xc8], cl
a_12db19:
    shl eax, 5
a_12db1c:
    mov edi, r8d
a_12db1f:
    xor eax, ecx
a_12db21:
    and edi, 0x7fff
a_12db27:
    and eax, 0x7fff
a_12db2c:
    inc esi
a_12db2e:
    mov ecx, eax
a_12db30:
    and esi, 0x7fff
a_12db36:
    add rcx, 0x14950
a_12db3d:
    mov r10w, word ptr [rbx + rcx*2 + 0xa]
a_12db43:
    mov word ptr [rbx + rdi*2 + 0x192aa], r10w
a_12db4c:
    mov word ptr [rbx + rcx*2 + 0xa], r8w
a_12db52:
    inc r8d
a_12db55:
    .byte 0xeb
    .byte (a_12daea - . - 1) & 0xff
a_12db57:
    cmp esi, 0x101
a_12db5d:
    .byte 0x0f, 0x87
    .long a_12dc03 - . - 4
a_12db63:
    mov eax, dword ptr [rbx + 0x24]
a_12db66:
    inc r13
a_12db69:
    movzx edi, byte ptr [r13 - 1]
a_12db6e:
    dec rbp
a_12db71:
    lea ecx, [rax + rsi]
a_12db74:
    and ecx, 0x7fff
a_12db7a:
    mov r8d, ecx
a_12db7d:
    cmp ecx, 0x100
a_12db83:
    mov byte ptr [rbx + r8 + 0xc8], dil
a_12db8b:
    .byte 0x77
    .byte (a_12db9b - . - 1) & 0xff
a_12db8d:
    add ecx, 0x8000
a_12db93:
    mov byte ptr [rbx + rcx + 0xc8], dil
a_12db9b:
    inc esi
a_12db9d:
    lea ecx, [rdx + rsi]
a_12dba0:
    mov dword ptr [rbx + 0x28], esi
a_12dba3:
    cmp ecx, 2
a_12dba6:
    .byte 0x76
    .byte (a_12dbf7 - . - 1) & 0xff
a_12dba8:
    add eax, esi
a_12dbaa:
    lea ecx, [rax - 3]
a_12dbad:
    sub eax, 2
a_12dbb0:
    mov esi, ecx
a_12dbb2:
    and eax, 0x7fff
a_12dbb7:
    and esi, 0x7fff
a_12dbbd:
    movzx eax, byte ptr [rbx + rax + 0xc8]
a_12dbc5:
    movzx r8d, byte ptr [rbx + rsi + 0xc8]
a_12dbce:
    shl eax, 5
a_12dbd1:
    shl r8d, 0xa
a_12dbd5:
    xor eax, r8d
a_12dbd8:
    xor eax, edi
a_12dbda:
    and eax, 0x7fff
a_12dbdf:
    add rax, 0x14950
a_12dbe5:
    mov di, word ptr [rbx + rax*2 + 0xa]
a_12dbea:
    mov word ptr [rbx + rsi*2 + 0x192aa], di
a_12dbf2:
    mov word ptr [rbx + rax*2 + 0xa], cx
a_12dbf7:
    test rbp, rbp
a_12dbfa:
    mov esi, dword ptr [rbx + 0x28]
a_12dbfd:
    .byte 0x0f, 0x85
    .long a_12db57 - . - 4
a_12dc03:
    mov eax, dword ptr [rbx + 0x28]
a_12dc06:
    mov dword ptr [rsp + 0xc], eax
a_12dc0a:
    mov eax, 0x8000
a_12dc0f:
    sub eax, dword ptr [rsp + 0xc]
a_12dc13:
    cmp eax, edx
a_12dc15:
    cmovbe edx, eax
a_12dc18:
    test r14d, r14d
a_12dc1b:
    mov dword ptr [rsp + 0x10], edx
a_12dc1f:
    mov dword ptr [rbx + 0x2c], edx
a_12dc22:
    .byte 0x75
    .byte (a_12dc32 - . - 1) & 0xff
a_12dc24:
    cmp dword ptr [rsp + 0xc], 0x101
a_12dc2c:
    .byte 0x0f, 0x86
    .long a_12e245 - . - 4
a_12dc32:
    mov r8d, dword ptr [rbx + 0x68]
a_12dc36:
    mov eax, 2
a_12dc3b:
    mov esi, dword ptr [rbx + 0x24]
a_12dc3e:
    mov ecx, dword ptr [rbx + 0x10]
a_12dc41:
    test r8d, r8d
a_12dc44:
    cmovne eax, r8d
a_12dc48:
    mov dword ptr [rsp + 0x14], esi
a_12dc4c:
    mov dword ptr [rsp + 0x18], ecx
a_12dc50:
    and esi, 0x7fff
a_12dc56:
    and ecx, 0x90000
a_12dc5c:
    .byte 0x74
    .byte (a_12dcb5 - . - 1) & 0xff
a_12dc5e:
    xor ecx, ecx
a_12dc60:
    cmp dword ptr [rsp + 0x10], 0
a_12dc65:
    .byte 0x0f, 0x84
    .long a_12dea1 - . - 4
a_12dc6b:
    mov ecx, dword ptr [rsp + 0x18]
a_12dc6f:
    and ecx, 0x80000
a_12dc75:
    .byte 0x0f, 0x85
    .long a_12e305 - . - 4
a_12dc7b:
    lea eax, [rsi - 1]
a_12dc7e:
    and eax, 0x7fff
a_12dc83:
    mov dl, byte ptr [rbx + rax + 0xc8]
a_12dc8a:
    xor eax, eax
a_12dc8c:
    cmp dword ptr [rsp + 0xc], eax
a_12dc90:
    .byte 0x74
    .byte (a_12dca2 - . - 1) & 0xff
a_12dc92:
    lea edi, [rsi + rax]
a_12dc95:
    cmp dl, byte ptr [rbx + rdi + 0xc8]
a_12dc9c:
    .byte 0x75
    .byte (a_12dca2 - . - 1) & 0xff
a_12dc9e:
    inc eax
a_12dca0:
    .byte 0xeb
    .byte (a_12dc8c - . - 1) & 0xff
a_12dca2:
    cmp eax, 2
a_12dca5:
    .byte 0x0f, 0x86
    .long a_12de9f - . - 4
a_12dcab:
    mov ecx, 1
a_12dcb0:
    .byte 0xe9
    .long a_12dea1 - . - 4
a_12dcb5:
    cmp dword ptr [rsp + 0xc], eax
a_12dcb9:
    .byte 0x0f, 0x86
    .long a_12dea1 - . - 4
a_12dcbf:
    xor edx, edx
a_12dcc1:
    cmp eax, 0x1f
a_12dcc4:
    seta dl
a_12dcc7:
    mov edi, dword ptr [rbx + rdx*4 + 0x14]
a_12dccb:
    mov edx, esi
a_12dccd:
    mov dword ptr [rsp + 0x34], edi
a_12dcd1:
    lea rdi, [rbx + 0xc8]
a_12dcd8:
    add rdx, rdi
a_12dcdb:
    mov qword ptr [rsp + 0x20], rdi
a_12dce0:
    lea edi, [rsi + rax]
a_12dce3:
    mov qword ptr [rsp + 0x28], rdx
a_12dce8:
    mov rdx, rdi
a_12dceb:
    mov dil, byte ptr [rbx + rdi + 0xc8]
a_12dcf3:
    dec edx
a_12dcf5:
    mov byte ptr [rsp + 0x1e], dil
a_12dcfa:
    mov dil, byte ptr [rbx + rdx + 0xc8]
a_12dd02:
    mov edx, esi
a_12dd04:
    mov byte ptr [rsp + 0x1f], dil
a_12dd09:
    dec dword ptr [rsp + 0x34]
a_12dd0d:
    .byte 0x0f, 0x84
    .long a_12de8c - . - 4
a_12dd13:
    mov dx, word ptr [rbx + rdx*2 + 0x192aa]
a_12dd1b:
    test dx, dx
a_12dd1e:
    .byte 0x0f, 0x84
    .long a_12de8c - . - 4
a_12dd24:
    mov edi, dword ptr [rsp + 0x14]
a_12dd28:
    sub edi, edx
a_12dd2a:
    movzx edi, di
a_12dd2d:
    cmp dword ptr [rsp + 0x10], edi
a_12dd31:
    .byte 0x0f, 0x82
    .long a_12de8c - . - 4
a_12dd37:
    and edx, 0x7fff
a_12dd3d:
    mov r15b, byte ptr [rsp + 0x1e]
a_12dd42:
    lea r10d, [rdx + rax]
a_12dd46:
    cmp byte ptr [rbx + r10 + 0xc8], r15b
a_12dd4e:
    mov r9, r10
a_12dd51:
    .byte 0x75
    .byte (a_12dd69 - . - 1) & 0xff
a_12dd53:
    mov r11b, byte ptr [rsp + 0x1f]
a_12dd58:
    dec r9d
a_12dd5b:
    cmp byte ptr [rbx + r9 + 0xc8], r11b
a_12dd63:
    .byte 0x0f, 0x84
    .long a_12de15 - . - 4
a_12dd69:
    mov dx, word ptr [rbx + rdx*2 + 0x192aa]
a_12dd71:
    test dx, dx
a_12dd74:
    .byte 0x0f, 0x84
    .long a_12de8c - . - 4
a_12dd7a:
    mov edi, dword ptr [rsp + 0x14]
a_12dd7e:
    sub edi, edx
a_12dd80:
    movzx edi, di
a_12dd83:
    cmp dword ptr [rsp + 0x10], edi
a_12dd87:
    .byte 0x0f, 0x82
    .long a_12de8c - . - 4
a_12dd8d:
    and edx, 0x7fff
a_12dd93:
    mov r11b, byte ptr [rsp + 0x1e]
a_12dd98:
    lea r10d, [rax + rdx]
a_12dd9c:
    cmp r11b, byte ptr [rbx + r10 + 0xc8]
a_12dda4:
    mov r9, r10
a_12dda7:
    .byte 0x75
    .byte (a_12ddbb - . - 1) & 0xff
a_12dda9:
    mov r15b, byte ptr [rsp + 0x1f]
a_12ddae:
    dec r9d
a_12ddb1:
    cmp r15b, byte ptr [rbx + r9 + 0xc8]
a_12ddb9:
    .byte 0x74
    .byte (a_12de15 - . - 1) & 0xff
a_12ddbb:
    mov dx, word ptr [rbx + rdx*2 + 0x192aa]
a_12ddc3:
    test dx, dx
a_12ddc6:
    .byte 0x0f, 0x84
    .long a_12de8c - . - 4
a_12ddcc:
    mov edi, dword ptr [rsp + 0x14]
a_12ddd0:
    sub edi, edx
a_12ddd2:
    movzx edi, di
a_12ddd5:
    cmp dword ptr [rsp + 0x10], edi
a_12ddd9:
    .byte 0x0f, 0x82
    .long a_12de8c - . - 4
a_12dddf:
    and edx, 0x7fff
a_12dde5:
    mov r15b, byte ptr [rsp + 0x1e]
a_12ddea:
    lea r10d, [rax + rdx]
a_12ddee:
    cmp r15b, byte ptr [rbx + r10 + 0xc8]
a_12ddf6:
    mov r9, r10
a_12ddf9:
    .byte 0x0f, 0x85
    .long a_12dd09 - . - 4
a_12ddff:
    mov r11b, byte ptr [rsp + 0x1f]
a_12de04:
    dec r9d
a_12de07:
    cmp r11b, byte ptr [rbx + r9 + 0xc8]
a_12de0f:
    .byte 0x0f, 0x85
    .long a_12dd09 - . - 4
a_12de15:
    test edi, edi
a_12de17:
    .byte 0x74
    .byte (a_12de8c - . - 1) & 0xff
a_12de19:
    mov r9d, edx
a_12de1c:
    add r9, qword ptr [rsp + 0x20]
a_12de21:
    mov qword ptr [rsp + 0x38], r9
a_12de26:
    xor r9d, r9d
a_12de29:
    mov r15, qword ptr [rsp + 0x38]
a_12de2e:
    mov r10d, r9d
a_12de31:
    mov r11, qword ptr [rsp + 0x28]
a_12de36:
    mov r15b, byte ptr [r15 + r9]
a_12de3a:
    cmp byte ptr [r11 + r9], r15b
a_12de3e:
    .byte 0x75
    .byte (a_12de4e - . - 1) & 0xff
a_12de40:
    lea r10d, [r9 + 1]
a_12de44:
    inc r9
a_12de47:
    cmp dword ptr [rsp + 0xc], r9d
a_12de4c:
    .byte 0x77
    .byte (a_12de29 - . - 1) & 0xff
a_12de4e:
    cmp r10d, eax
a_12de51:
    .byte 0x0f, 0x86
    .long a_12dd09 - . - 4
a_12de57:
    cmp r10d, dword ptr [rsp + 0xc]
a_12de5c:
    .byte 0x74
    .byte (a_12de87 - . - 1) & 0xff
a_12de5e:
    lea ecx, [r10 + rsi]
a_12de62:
    mov rax, rcx
a_12de65:
    mov cl, byte ptr [rbx + rcx + 0xc8]
a_12de6c:
    dec eax
a_12de6e:
    mov al, byte ptr [rbx + rax + 0xc8]
a_12de75:
    mov byte ptr [rsp + 0x1e], cl
a_12de79:
    mov ecx, edi
a_12de7b:
    mov byte ptr [rsp + 0x1f], al
a_12de7f:
    mov eax, r10d
a_12de82:
    .byte 0xe9
    .long a_12dd09 - . - 4
a_12de87:
    mov eax, r10d
a_12de8a:
    mov ecx, edi
a_12de8c:
    cmp eax, 3
a_12de8f:
    .byte 0x75
    .byte (a_12dea1 - . - 1) & 0xff
a_12de91:
    cmp ecx, 0x1fff
a_12de97:
    .byte 0x0f, 0x87
    .long a_12dfd1 - . - 4
a_12de9d:
    .byte 0xeb
    .byte (a_12dea1 - . - 1) & 0xff
a_12de9f:
    xor eax, eax
a_12dea1:
    cmp esi, ecx
a_12dea3:
    .byte 0x0f, 0x84
    .long a_12dfd1 - . - 4
a_12dea9:
    bt dword ptr [rsp + 0x18], 0x11
a_12deaf:
    .byte 0x73
    .byte (a_12deba - . - 1) & 0xff
a_12deb1:
    cmp eax, 5
a_12deb4:
    .byte 0x0f, 0x86
    .long a_12dfd1 - . - 4
a_12deba:
    test r8d, r8d
a_12debd:
    mov r9, qword ptr [rbx + 0x30]
a_12dec1:
    .byte 0x0f, 0x84
    .long a_12e094 - . - 4
a_12dec7:
    cmp r8d, eax
a_12deca:
    mov edi, dword ptr [rbx + 0x54]
a_12decd:
    .byte 0x0f, 0x83
    .long a_12dfda - . - 4
a_12ded3:
    mov r8d, dword ptr [rbx + 0x6c]
a_12ded7:
    inc edi
a_12ded9:
    mov dword ptr [rbx + 0x54], edi
a_12dedc:
    lea rdi, [r9 + 1]
a_12dee0:
    mov qword ptr [rbx + 0x30], rdi
a_12dee4:
    mov byte ptr [r9], r8b
a_12dee7:
    movzx edx, r8b
a_12deeb:
    mov rdi, qword ptr [rbx + 0x38]
a_12deef:
    shr byte ptr [rdi], 1
a_12def1:
    mov edi, dword ptr [rbx + 0x50]
a_12def4:
    dec edi
a_12def6:
    .byte 0x74
    .byte (a_12defd - . - 1) & 0xff
a_12def8:
    mov dword ptr [rbx + 0x50], edi
a_12defb:
    .byte 0xeb
    .byte (a_12df14 - . - 1) & 0xff
a_12defd:
    mov rdi, qword ptr [rbx + 0x30]
a_12df01:
    mov dword ptr [rbx + 0x50], 8
a_12df08:
    lea r8, [rdi + 1]
a_12df0c:
    mov qword ptr [rbx + 0x38], rdi
a_12df10:
    mov qword ptr [rbx + 0x30], r8
a_12df14:
    inc word ptr [rbx + rdx*2 + 0x81ca]
a_12df1c:
    cmp eax, 0x7f
a_12df1f:
    mov rdx, qword ptr [rbx + 0x30]
a_12df23:
    .byte 0x0f, 0x86
    .long a_12e1a6 - . - 4
a_12df29:
    lea esi, [rax - 3]
a_12df2c:
    add dword ptr [rbx + 0x54], eax
a_12df2f:
    dec ecx
a_12df31:
    mov byte ptr [rdx], sil
a_12df34:
    mov edi, ecx
a_12df36:
    mov rdx, qword ptr [rbx + 0x30]
a_12df3a:
    shr edi, 8
a_12df3d:
    mov byte ptr [rdx + 1], cl
a_12df40:
    mov rdx, qword ptr [rbx + 0x30]
a_12df44:
    mov byte ptr [rdx + 2], dil
a_12df48:
    mov rsi, qword ptr [rbx + 0x38]
a_12df4c:
    add qword ptr [rbx + 0x30], 3
a_12df51:
    mov dl, byte ptr [rsi]
a_12df53:
    shr dl, 1
a_12df55:
    or edx, 0xffffff80
a_12df58:
    mov byte ptr [rsi], dl
a_12df5a:
    mov esi, dword ptr [rbx + 0x50]
a_12df5d:
    dec esi
a_12df5f:
    .byte 0x74
    .byte (a_12df66 - . - 1) & 0xff
a_12df61:
    mov dword ptr [rbx + 0x50], esi
a_12df64:
    .byte 0xeb
    .byte (a_12df7d - . - 1) & 0xff
a_12df66:
    mov rdx, qword ptr [rbx + 0x30]
a_12df6a:
    mov dword ptr [rbx + 0x50], 8
a_12df71:
    lea rsi, [rdx + 1]
a_12df75:
    mov qword ptr [rbx + 0x38], rdx
a_12df79:
    mov qword ptr [rbx + 0x30], rsi
a_12df7d:
    mov edx, ecx
a_12df7f:
    lea rsi, [rip + d_1843c8]
a_12df86:
    and edx, 0x1ff
a_12df8c:
    mov sil, byte ptr [rsi + rdx]
a_12df90:
    mov edx, edi
a_12df92:
    and edx, 0x7f
a_12df95:
    lea rdi, [rip + d_184148]
a_12df9c:
    cmp ecx, 0x1ff
a_12dfa2:
    movzx edx, byte ptr [rdi + rdx]
a_12dfa6:
    .byte 0x77
    .byte (a_12dfac - . - 1) & 0xff
a_12dfa8:
    movzx edx, sil
a_12dfac:
    mov edx, edx
a_12dfae:
    lea rcx, [rip + d_1846c8]
a_12dfb5:
    inc word ptr [rbx + rdx*2 + 0x840a]
a_12dfbd:
    lea edx, [rax - 3]
a_12dfc0:
    movzx edx, word ptr [rcx + rdx*2]
a_12dfc4:
    inc word ptr [rbx + rdx*2 + 0x81ca]
a_12dfcc:
    .byte 0xe9
    .long a_12e088 - . - 4
a_12dfd1:
    test r8d, r8d
a_12dfd4:
    .byte 0x0f, 0x84
    .long a_12e098 - . - 4
a_12dfda:
    mov rax, qword ptr [rbx + 0x30]
a_12dfde:
    lea edx, [r8 - 3]
a_12dfe2:
    add dword ptr [rbx + 0x54], r8d
a_12dfe6:
    mov ecx, dword ptr [rbx + 0x64]
a_12dfe9:
    mov byte ptr [rax], dl
a_12dfeb:
    mov rax, qword ptr [rbx + 0x30]
a_12dfef:
    dec ecx
a_12dff1:
    mov esi, ecx
a_12dff3:
    shr esi, 8
a_12dff6:
    mov byte ptr [rax + 1], cl
a_12dff9:
    mov rax, qword ptr [rbx + 0x30]
a_12dffd:
    mov byte ptr [rax + 2], sil
a_12e001:
    mov rdx, qword ptr [rbx + 0x38]
a_12e005:
    add qword ptr [rbx + 0x30], 3
a_12e00a:
    mov al, byte ptr [rdx]
a_12e00c:
    shr al, 1
a_12e00e:
    or eax, 0xffffff80
a_12e011:
    mov byte ptr [rdx], al
a_12e013:
    mov edx, dword ptr [rbx + 0x50]
a_12e016:
    dec edx
a_12e018:
    .byte 0x74
    .byte (a_12e01f - . - 1) & 0xff
a_12e01a:
    mov dword ptr [rbx + 0x50], edx
a_12e01d:
    .byte 0xeb
    .byte (a_12e036 - . - 1) & 0xff
a_12e01f:
    mov rax, qword ptr [rbx + 0x30]
a_12e023:
    mov dword ptr [rbx + 0x50], 8
a_12e02a:
    lea rdx, [rax + 1]
a_12e02e:
    mov qword ptr [rbx + 0x38], rax
a_12e032:
    mov qword ptr [rbx + 0x30], rdx
a_12e036:
    mov eax, ecx
a_12e038:
    lea rdi, [rip + d_1843c8]
a_12e03f:
    and eax, 0x1ff
a_12e044:
    mov dl, byte ptr [rdi + rax]
a_12e047:
    mov eax, esi
a_12e049:
    and eax, 0x7f
a_12e04c:
    lea rsi, [rip + d_184148]
a_12e053:
    cmp ecx, 0x1ff
a_12e059:
    movzx eax, byte ptr [rsi + rax]
a_12e05d:
    .byte 0x77
    .byte (a_12e062 - . - 1) & 0xff
a_12e05f:
    movzx eax, dl
a_12e062:
    mov eax, eax
a_12e064:
    lea edx, [r8 - 3]
a_12e068:
    inc word ptr [rbx + rax*2 + 0x840a]
a_12e070:
    lea rax, [rip + d_1846c8]
a_12e077:
    movzx eax, word ptr [rax + rdx*2]
a_12e07b:
    inc word ptr [rbx + rax*2 + 0x81ca]
a_12e083:
    mov eax, dword ptr [rbx + 0x68]
a_12e086:
    dec eax
a_12e088:
    mov dword ptr [rbx + 0x68], 0
a_12e08f:
    .byte 0xe9
    .long a_12e1bc - . - 4
a_12e094:
    test ecx, ecx
a_12e096:
    .byte 0x75
    .byte (a_12e0e9 - . - 1) & 0xff
a_12e098:
    mov rdx, qword ptr [rbx + 0x30]
a_12e09c:
    movzx eax, byte ptr [rbx + rsi + 0xc8]
a_12e0a4:
    inc dword ptr [rbx + 0x54]
a_12e0a7:
    lea rsi, [rdx + 1]
a_12e0ab:
    mov qword ptr [rbx + 0x30], rsi
a_12e0af:
    mov byte ptr [rdx], al
a_12e0b1:
    mov rdx, qword ptr [rbx + 0x38]
a_12e0b5:
    shr byte ptr [rdx], 1
a_12e0b7:
    mov edx, dword ptr [rbx + 0x50]
a_12e0ba:
    dec edx
a_12e0bc:
    .byte 0x74
    .byte (a_12e0c3 - . - 1) & 0xff
a_12e0be:
    mov dword ptr [rbx + 0x50], edx
a_12e0c1:
    .byte 0xeb
    .byte (a_12e0da - . - 1) & 0xff
a_12e0c3:
    mov rdx, qword ptr [rbx + 0x30]
a_12e0c7:
    mov dword ptr [rbx + 0x50], 8
a_12e0ce:
    lea rcx, [rdx + 1]
a_12e0d2:
    mov qword ptr [rbx + 0x38], rdx
a_12e0d6:
    mov qword ptr [rbx + 0x30], rcx
a_12e0da:
    cdqe
a_12e0dc:
    inc word ptr [rbx + rax*2 + 0x81ca]
a_12e0e4:
    .byte 0xe9
    .long a_12e1b7 - . - 4
a_12e0e9:
    mov edx, dword ptr [rsp + 0x18]
a_12e0ed:
    and edx, 0x10000
a_12e0f3:
    or edx, dword ptr [rbx + 0x1c]
a_12e0f6:
    .byte 0x75
    .byte (a_12e101 - . - 1) & 0xff
a_12e0f8:
    cmp eax, 0x7f
a_12e0fb:
    .byte 0x0f, 0x86
    .long a_12e1a6 - . - 4
a_12e101:
    lea edx, [rax - 3]
a_12e104:
    add dword ptr [rbx + 0x54], eax
a_12e107:
    dec ecx
a_12e109:
    mov byte ptr [r9], dl
a_12e10c:
    mov edi, ecx
a_12e10e:
    mov rdx, qword ptr [rbx + 0x30]
a_12e112:
    shr edi, 8
a_12e115:
    mov byte ptr [rdx + 1], cl
a_12e118:
    mov rdx, qword ptr [rbx + 0x30]
a_12e11c:
    mov byte ptr [rdx + 2], dil
a_12e120:
    mov rsi, qword ptr [rbx + 0x38]
a_12e124:
    add qword ptr [rbx + 0x30], 3
a_12e129:
    mov dl, byte ptr [rsi]
a_12e12b:
    shr dl, 1
a_12e12d:
    or edx, 0xffffff80
a_12e130:
    mov byte ptr [rsi], dl
a_12e132:
    mov esi, dword ptr [rbx + 0x50]
a_12e135:
    dec esi
a_12e137:
    .byte 0x74
    .byte (a_12e13e - . - 1) & 0xff
a_12e139:
    mov dword ptr [rbx + 0x50], esi
a_12e13c:
    .byte 0xeb
    .byte (a_12e155 - . - 1) & 0xff
a_12e13e:
    mov rdx, qword ptr [rbx + 0x30]
a_12e142:
    mov dword ptr [rbx + 0x50], 8
a_12e149:
    lea rsi, [rdx + 1]
a_12e14d:
    mov qword ptr [rbx + 0x38], rdx
a_12e151:
    mov qword ptr [rbx + 0x30], rsi
a_12e155:
    mov edx, ecx
a_12e157:
    lea rsi, [rip + d_1843c8]
a_12e15e:
    and edx, 0x1ff
a_12e164:
    mov sil, byte ptr [rsi + rdx]
a_12e168:
    mov edx, edi
a_12e16a:
    and edx, 0x7f
a_12e16d:
    lea rdi, [rip + d_184148]
a_12e174:
    cmp ecx, 0x1ff
a_12e17a:
    movzx edx, byte ptr [rdi + rdx]
a_12e17e:
    .byte 0x77
    .byte (a_12e184 - . - 1) & 0xff
a_12e180:
    movzx edx, sil
a_12e184:
    mov edx, edx
a_12e186:
    lea rcx, [rip + d_1846c8]
a_12e18d:
    inc word ptr [rbx + rdx*2 + 0x840a]
a_12e195:
    lea edx, [rax - 3]
a_12e198:
    movzx edx, word ptr [rcx + rdx*2]
a_12e19c:
    inc word ptr [rbx + rdx*2 + 0x81ca]
a_12e1a4:
    .byte 0xeb
    .byte (a_12e1bc - . - 1) & 0xff
a_12e1a6:
    movzx edx, byte ptr [rbx + rsi + 0xc8]
a_12e1ae:
    mov dword ptr [rbx + 0x64], ecx
a_12e1b1:
    mov dword ptr [rbx + 0x68], eax
a_12e1b4:
    mov dword ptr [rbx + 0x6c], edx
a_12e1b7:
    mov eax, 1
a_12e1bc:
    add dword ptr [rbx + 0x2c], eax
a_12e1bf:
    mov edx, 0x8000
a_12e1c4:
    add dword ptr [rbx + 0x24], eax
a_12e1c7:
    sub dword ptr [rbx + 0x28], eax
a_12e1ca:
    mov eax, dword ptr [rbx + 0x2c]
a_12e1cd:
    cmp eax, edx
a_12e1cf:
    cmova eax, edx
a_12e1d2:
    lea rdx, [rbx + 0x192a2]
a_12e1d9:
    mov dword ptr [rbx + 0x2c], eax
a_12e1dc:
    mov rax, qword ptr [rbx + 0x30]
a_12e1e0:
    cmp rax, rdx
a_12e1e3:
    .byte 0x77
    .byte (a_12e212 - . - 1) & 0xff
a_12e1e5:
    mov edx, dword ptr [rbx + 0x54]
a_12e1e8:
    cmp edx, 0x7c00
a_12e1ee:
    .byte 0x0f, 0x86
    .long a_12da76 - . - 4
a_12e1f4:
    lea rcx, [rbx + 0x92aa]
a_12e1fb:
    sub rax, rcx
a_12e1fe:
    imul eax, eax, 0x73
a_12e201:
    shr eax, 7
a_12e204:
    cmp edx, eax
a_12e206:
    .byte 0x76
    .byte (a_12e212 - . - 1) & 0xff
a_12e208:
    test byte ptr [rbx + 0x12], 8
a_12e20c:
    .byte 0x0f, 0x84
    .long a_12da76 - . - 4
a_12e212:
    mov qword ptr [rbx + 0xb0], r13
a_12e219:
    xor esi, esi
a_12e21b:
    mov qword ptr [rbx + 0xb8], rbp
a_12e222:
    mov rdi, rbx
a_12e225:
    call a_12b21c
a_12e22a:
    test eax, eax
a_12e22c:
    .byte 0x0f, 0x84
    .long a_12da76 - . - 4
a_12e232:
    .byte 0x78
    .byte (a_12e2a3 - . - 1) & 0xff
a_12e234:
    .byte 0xeb
    .byte (a_12e253 - . - 1) & 0xff
a_12e236:
    test r14d, r14d
a_12e239:
    .byte 0x74
    .byte (a_12e245 - . - 1) & 0xff
a_12e23b:
    cmp dword ptr [rbx + 0x28], 0
a_12e23f:
    .byte 0x0f, 0x85
    .long a_12da7f - . - 4
a_12e245:
    mov qword ptr [rbx + 0xb0], r13
a_12e24c:
    mov qword ptr [rbx + 0xb8], rbp
a_12e253:
    test dword ptr [rbx + 0x10], 0x3000
a_12e25a:
    .byte 0x74
    .byte (a_12e279 - . - 1) & 0xff
a_12e25c:
    test r12, r12
a_12e25f:
    .byte 0x74
    .byte (a_12e279 - . - 1) & 0xff
a_12e261:
    mov rdx, qword ptr [rbx + 0xb0]
a_12e268:
    mov rsi, r12
a_12e26b:
    mov edi, dword ptr [rbx + 0x20]
a_12e26e:
    sub rdx, r12
a_12e271:
    call a_12d58e
a_12e276:
    mov dword ptr [rbx + 0x20], eax
a_12e279:
    test r14d, r14d
a_12e27c:
    .byte 0x74
    .byte (a_12e2e7 - . - 1) & 0xff
a_12e27e:
    cmp dword ptr [rbx + 0x28], 0
a_12e282:
    .byte 0x75
    .byte (a_12e2e7 - . - 1) & 0xff
a_12e284:
    cmp qword ptr [rbx + 0xb8], 0
a_12e28c:
    .byte 0x75
    .byte (a_12e2e7 - . - 1) & 0xff
a_12e28e:
    cmp dword ptr [rbx + 0x74], 0
a_12e292:
    .byte 0x75
    .byte (a_12e2e7 - . - 1) & 0xff
a_12e294:
    mov esi, r14d
a_12e297:
    mov rdi, rbx
a_12e29a:
    call a_12b21c
a_12e29f:
    test eax, eax
a_12e2a1:
    .byte 0x79
    .byte (a_12e2ab - . - 1) & 0xff
a_12e2a3:
    mov eax, dword ptr [rbx + 0x84]
a_12e2a9:
    .byte 0xeb
    .byte (a_12e30c - . - 1) & 0xff
a_12e2ab:
    mov eax, dword ptr [rsp + 0x30]
a_12e2af:
    cmp r14d, 3
a_12e2b3:
    mov dword ptr [rbx + 0x78], eax
a_12e2b6:
    .byte 0x75
    .byte (a_12e2e7 - . - 1) & 0xff
a_12e2b8:
    lea rdi, [rbx + 0x292aa]
a_12e2bf:
    mov edx, 0x10000
a_12e2c4:
    xor esi, esi
a_12e2c6:
    call qword ptr [rip + d_18a650]
a_12e2cc:
    lea rdi, [rbx + 0x192aa]
a_12e2d3:
    mov edx, 0x10000
a_12e2d8:
    xor esi, esi
a_12e2da:
    call qword ptr [rip + d_18a650]
a_12e2e0:
    mov dword ptr [rbx + 0x2c], 0
a_12e2e7:
    mov rdi, rbx
a_12e2ea:
    call a_12b7b3
a_12e2ef:
    mov dword ptr [rbx + 0x84], eax
a_12e2f5:
    .byte 0xeb
    .byte (a_12e30c - . - 1) & 0xff
a_12e2f7:
    test rax, rax
a_12e2fa:
    .byte 0x0f, 0x85
    .long a_12da23 - . - 4
a_12e300:
    .byte 0xe9
    .long a_12da2f - . - 4
a_12e305:
    xor ecx, ecx
a_12e307:
    .byte 0xe9
    .long a_12dea1 - . - 4
a_12e30c:
    add rsp, 0x48
a_12e310:
    pop rbx
a_12e311:
    pop rbp
a_12e312:
    pop r12
a_12e314:
    pop r13
a_12e316:
    pop r14
a_12e318:
    pop r15
a_12e31a:
    ret
a_12e31b:
    ret
