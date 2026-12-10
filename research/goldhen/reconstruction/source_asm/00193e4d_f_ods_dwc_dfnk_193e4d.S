/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_193e4d, "ax"
    .globl f_ods_dwc_dfnk_193e4d
f_ods_dwc_dfnk_193e4d:
a_193e4d:
    endbr64
a_193e51:
    push r15
a_193e53:
    push r14
a_193e55:
    push r13
a_193e57:
    push r12
a_193e59:
    push rbp
a_193e5a:
    mov rbp, rdi
a_193e5d:
    push rbx
a_193e5e:
    mov rbx, rsi
a_193e61:
    mov rdi, rbx
a_193e64:
    xor esi, esi
a_193e66:
    sub rsp, 0x18
a_193e6a:
    mov edx, 0x25
a_193e6f:
    call qword ptr [rip + 0x1303]
a_193e75:
    lea r8, [rbp + 0x10]
a_193e79:
    mov rdi, rbp
a_193e7c:
    xor esi, esi
a_193e7e:
    mov r9d, 1
a_193e84:
    movabs r10, 0xc0000000010101
a_193e8e:
    mov rax, rdi
a_193e91:
    mov dl, byte ptr [rdi]
a_193e93:
    inc rdi
a_193e96:
    cmp dl, 0xf0
a_193e99:
    .byte 0x74
    .byte (a_193ee4 - . - 1) & 0xff
a_193e9b:
    .byte 0x77
    .byte (a_193ec8 - . - 1) & 0xff
a_193e9d:
    cmp dl, 0x26
a_193ea0:
    .byte 0x74
    .byte (a_193eed - . - 1) & 0xff
a_193ea2:
    lea ecx, [rdx - 0x2e]
a_193ea5:
    cmp cl, 0x39
a_193ea8:
    .byte 0x77
    .byte (a_193f01 - . - 1) & 0xff
a_193eaa:
    mov r11, r9
a_193ead:
    shl r11, cl
a_193eb0:
    test r11, r10
a_193eb3:
    .byte 0x75
    .byte (a_193eed - . - 1) & 0xff
a_193eb5:
    cmp cl, 0x39
a_193eb8:
    .byte 0x74
    .byte (a_193ef5 - . - 1) & 0xff
a_193eba:
    cmp cl, 0x38
a_193ebd:
    .byte 0x75
    .byte (a_193f01 - . - 1) & 0xff
a_193ebf:
    mov byte ptr [rbx + 4], 0x66
a_193ec3:
    or esi, 8
a_193ec6:
    .byte 0xeb
    .byte (a_193efc - . - 1) & 0xff
a_193ec8:
    cmp dl, 0xf2
a_193ecb:
    .byte 0x74
    .byte (a_193edb - . - 1) & 0xff
a_193ecd:
    cmp dl, 0xf3
a_193ed0:
    .byte 0x75
    .byte (a_193f01 - . - 1) & 0xff
a_193ed2:
    mov byte ptr [rbx + 1], 0xf3
a_193ed6:
    or esi, 4
a_193ed9:
    .byte 0xeb
    .byte (a_193efc - . - 1) & 0xff
a_193edb:
    mov byte ptr [rbx + 1], 0xf2
a_193edf:
    or esi, 2
a_193ee2:
    .byte 0xeb
    .byte (a_193efc - . - 1) & 0xff
a_193ee4:
    mov byte ptr [rbx + 2], 0xf0
a_193ee8:
    or esi, 0x20
a_193eeb:
    .byte 0xeb
    .byte (a_193efc - . - 1) & 0xff
a_193eed:
    mov byte ptr [rbx + 3], dl
a_193ef0:
    or esi, 0x40
a_193ef3:
    .byte 0xeb
    .byte (a_193efc - . - 1) & 0xff
a_193ef5:
    mov byte ptr [rbx + 5], 0x67
a_193ef9:
    or esi, 0x10
a_193efc:
    cmp rdi, r8
a_193eff:
    .byte 0x75
    .byte (a_193e8e - . - 1) & 0xff
a_193f01:
    movzx r8d, sil
a_193f05:
    mov cl, 1
a_193f07:
    shl r8d, 0x17
a_193f0b:
    test sil, sil
a_193f0e:
    cmove esi, ecx
a_193f11:
    mov ecx, edx
a_193f13:
    and ecx, 0xfffffff0
a_193f16:
    cmp cl, 0x40
a_193f19:
    .byte 0x74
    .byte (a_193f27 - . - 1) & 0xff
a_193f1b:
    mov dword ptr [rbx + 0x21], r8d
a_193f1f:
    mov rax, rdi
a_193f22:
    xor r10d, r10d
a_193f25:
    .byte 0xeb
    .byte (a_193f85 - . - 1) & 0xff
a_193f27:
    movzx ecx, dl
a_193f2a:
    or r8d, 0x40000000
a_193f31:
    mov r10d, ecx
a_193f34:
    mov dword ptr [rbx + 0x21], r8d
a_193f38:
    sar r10d, 3
a_193f3c:
    and r10d, 1
a_193f40:
    test r10b, r10b
a_193f43:
    mov byte ptr [rbx + 7], r10b
a_193f47:
    .byte 0x74
    .byte (a_193f58 - . - 1) & 0xff
a_193f49:
    mov r8b, byte ptr [rdi]
a_193f4c:
    and r8d, 0xfffffff8
a_193f50:
    cmp r8b, 0xb8
a_193f54:
    sete r10b
a_193f58:
    mov r8d, ecx
a_193f5b:
    sar ecx, 1
a_193f5d:
    sar r8d, 2
a_193f61:
    and ecx, 1
a_193f64:
    and edx, 1
a_193f67:
    and r8d, 1
a_193f6b:
    mov byte ptr [rbx + 9], cl
a_193f6e:
    add rax, 2
a_193f72:
    mov byte ptr [rbx + 8], r8b
a_193f76:
    mov byte ptr [rbx + 0xa], dl
a_193f79:
    mov dl, byte ptr [rdi]
a_193f7b:
    mov ecx, edx
a_193f7d:
    and ecx, 0xfffffff0
a_193f80:
    cmp cl, 0x40
a_193f83:
    .byte 0x74
    .byte (a_193fdf - . - 1) & 0xff
a_193f85:
    cmp dl, 0xf
a_193f88:
    mov byte ptr [rbx + 0xb], dl
a_193f8b:
    .byte 0x75
    .byte (a_193f9e - . - 1) & 0xff
a_193f8d:
    mov dl, byte ptr [rax]
a_193f8f:
    lea r8, [rip + d_194f12]
a_193f96:
    inc rax
a_193f99:
    mov byte ptr [rbx + 0xc], dl
a_193f9c:
    .byte 0xeb
    .byte (a_193fbe - . - 1) & 0xff
a_193f9e:
    lea ecx, [rdx + 0x60]
a_193fa1:
    lea r8, [rip + d_194ec8]
a_193fa8:
    cmp cl, 3
a_193fab:
    .byte 0x77
    .byte (a_193fbe - . - 1) & 0xff
a_193fad:
    inc r10d
a_193fb0:
    test sil, 0x10
a_193fb4:
    .byte 0x74
    .byte (a_193fbb - . - 1) & 0xff
a_193fb6:
    or esi, 8
a_193fb9:
    .byte 0xeb
    .byte (a_193fbe - . - 1) & 0xff
a_193fbb:
    and esi, 0xfffffff7
a_193fbe:
    mov ecx, edx
a_193fc0:
    mov edi, edx
a_193fc2:
    shr cl, 2
a_193fc5:
    and edi, 3
a_193fc8:
    movzx ecx, cl
a_193fcb:
    movzx ecx, byte ptr [r8 + rcx]
a_193fd0:
    add ecx, edi
a_193fd2:
    movsxd rcx, ecx
a_193fd5:
    mov dil, byte ptr [r8 + rcx]
a_193fd9:
    cmp dil, 0xff
a_193fdd:
    .byte 0x75
    .byte (a_193ffa - . - 1) & 0xff
a_193fdf:
    mov ecx, edx
a_193fe1:
    or dword ptr [rbx + 0x21], 0x3000
a_193fe8:
    and ecx, 0xfd
a_193fee:
    cmp ecx, 0x24
a_193ff1:
    sete dil
a_193ff5:
    xor r11d, r11d
a_193ff8:
    .byte 0xeb
    .byte (a_194012 - . - 1) & 0xff
a_193ffa:
    xor r11d, r11d
a_193ffd:
    test dil, dil
a_194000:
    .byte 0x79
    .byte (a_194012 - . - 1) & 0xff
a_194002:
    and edi, 0x7f
a_194005:
    mov cx, word ptr [r8 + rdi]
a_19400a:
    mov edi, ecx
a_19400c:
    movzx ecx, ch
a_19400f:
    mov r11d, ecx
a_194012:
    mov r12b, byte ptr [rbx + 0xc]
a_194016:
    test r12b, r12b
a_194019:
    .byte 0x74
    .byte (a_19404c - . - 1) & 0xff
a_19401b:
    mov ecx, edx
a_19401d:
    lea r8, [rip + d_195004]
a_194024:
    shr cl, 2
a_194027:
    mov r9d, edx
a_19402a:
    movzx ecx, cl
a_19402d:
    and r9d, 3
a_194031:
    movzx ecx, byte ptr [r8 + rcx]
a_194036:
    mov r15d, esi
a_194039:
    add ecx, r9d
a_19403c:
    movsxd rcx, ecx
a_19403f:
    and r15b, byte ptr [r8 + rcx]
a_194043:
    .byte 0x74
    .byte (a_19404c - . - 1) & 0xff
a_194045:
    or dword ptr [rbx + 0x21], 0x3000
a_19404c:
    mov r14d, esi
a_19404f:
    and r14d, 0x20
a_194053:
    test dil, 1
a_194057:
    .byte 0x0f, 0x84
    .long a_19411e - . - 4
a_19405d:
    mov r15d, dword ptr [rbx + 0x21]
a_194061:
    mov ecx, r15d
a_194064:
    or ecx, 1
a_194067:
    mov dword ptr [rbx + 0x21], ecx
a_19406a:
    movzx ecx, byte ptr [rax]
a_19406d:
    mov r8d, ecx
a_194070:
    mov r13d, ecx
a_194073:
    mov byte ptr [rbx + 0xd], cl
a_194076:
    sar ecx, 3
a_194079:
    mov dword ptr [rsp + 0xc], ecx
a_19407d:
    shr r8b, 6
a_194081:
    mov r9b, byte ptr [rsp + 0xc]
a_194086:
    and r13d, 7
a_19408a:
    mov byte ptr [rbx + 0xe], r8b
a_19408e:
    mov byte ptr [rbx + 0x10], r13b
a_194092:
    and r9d, 7
a_194096:
    test r11b, r11b
a_194099:
    mov byte ptr [rbx + 0xf], r9b
a_19409d:
    .byte 0x74
    .byte (a_1940b6 - . - 1) & 0xff
a_19409f:
    mov ecx, r9d
a_1940a2:
    shl r11d, cl
a_1940a5:
    and r11b, 0x80
a_1940a9:
    .byte 0x74
    .byte (a_1940b6 - . - 1) & 0xff
a_1940ab:
    or r15d, 0x3001
a_1940b2:
    mov dword ptr [rbx + 0x21], r15d
a_1940b6:
    test r12b, r12b
a_1940b9:
    .byte 0x0f, 0x85
    .long a_1941fc - . - 4
a_1940bf:
    lea ecx, [rdx + 0x27]
a_1940c2:
    cmp cl, 6
a_1940c5:
    .byte 0x0f, 0x87
    .long a_19424b - . - 4
a_1940cb:
    cmp r8b, 3
a_1940cf:
    movzx ecx, cl
a_1940d2:
    .byte 0x75
    .byte (a_1940f4 - . - 1) & 0xff
a_1940d4:
    lea r15, [rip + d_194ec8]
a_1940db:
    movzx r11d, r9b
a_1940df:
    lea rcx, [r15 + rcx*8 + 0x104]
a_1940e7:
    movzx r11d, byte ptr [rcx + r11]
a_1940ec:
    mov ecx, r13d
a_1940ef:
    mov r15d, r11d
a_1940f2:
    .byte 0xeb
    .byte (a_194106 - . - 1) & 0xff
a_1940f4:
    lea r11, [rip + d_194fc5]
a_1940fb:
    movzx r11d, byte ptr [rcx + r11]
a_194100:
    mov ecx, r9d
a_194103:
    mov r15d, r11d
a_194106:
    shl r15d, cl
a_194109:
    test r15b, r15b
a_19410c:
    .byte 0x0f, 0x89
    .long a_19424b - . - 4
a_194112:
    or dword ptr [rbx + 0x21], 0x3000
a_194119:
    .byte 0xe9
    .long a_19424b - . - 4
a_19411e:
    test r14b, r14b
a_194121:
    .byte 0x74
    .byte (a_19412a - . - 1) & 0xff
a_194123:
    or dword ptr [rbx + 0x21], 0x9000
a_19412a:
    mov ecx, edi
a_19412c:
    and ecx, 0x40
a_19412f:
    test dil, 0x10
a_194133:
    .byte 0x74
    .byte (a_19418b - . - 1) & 0xff
a_194135:
    test cl, cl
a_194137:
    mov edx, dword ptr [rbx + 0x21]
a_19413a:
    .byte 0x74
    .byte (a_19415c - . - 1) & 0xff
a_19413c:
    and sil, 8
a_194140:
    .byte 0x74
    .byte (a_1941b7 - . - 1) & 0xff
a_194142:
    or edx, 0x208
a_194148:
    add rax, 2
a_19414c:
    mov dword ptr [rbx + 0x21], edx
a_19414f:
    mov dx, word ptr [rax - 2]
a_194153:
    mov word ptr [rbx + 0x15], dx
a_194157:
    .byte 0xe9
    .long a_1941e0 - . - 4
a_19415c:
    test r10b, r10b
a_19415f:
    .byte 0x74
    .byte (a_194175 - . - 1) & 0xff
a_194161:
    or edx, 0x20
a_194164:
    add rax, 8
a_194168:
    mov dword ptr [rbx + 0x21], edx
a_19416b:
    mov rdx, qword ptr [rax - 8]
a_19416f:
    mov qword ptr [rbx + 0x15], rdx
a_194173:
    .byte 0xeb
    .byte (a_19418b - . - 1) & 0xff
a_194175:
    and sil, 8
a_194179:
    .byte 0x75
    .byte (a_194191 - . - 1) & 0xff
a_19417b:
    or edx, 0x10
a_19417e:
    add rax, 4
a_194182:
    mov dword ptr [rbx + 0x21], edx
a_194185:
    mov edx, dword ptr [rax - 4]
a_194188:
    mov dword ptr [rbx + 0x15], edx
a_19418b:
    test dil, 4
a_19418f:
    .byte 0x74
    .byte (a_1941a0 - . - 1) & 0xff
a_194191:
    mov dx, word ptr [rax]
a_194194:
    add rax, 2
a_194198:
    or dword ptr [rbx + 0x21], 8
a_19419c:
    mov word ptr [rbx + 0x15], dx
a_1941a0:
    test dil, 2
a_1941a4:
    .byte 0x74
    .byte (a_1941b3 - . - 1) & 0xff
a_1941a6:
    or dword ptr [rbx + 0x21], 4
a_1941aa:
    inc rax
a_1941ad:
    mov dl, byte ptr [rax - 1]
a_1941b0:
    mov byte ptr [rbx + 0x15], dl
a_1941b3:
    test cl, cl
a_1941b5:
    .byte 0x74
    .byte (a_1941ca - . - 1) & 0xff
a_1941b7:
    or dword ptr [rbx + 0x21], 0x210
a_1941be:
    add rax, 4
a_1941c2:
    mov edx, dword ptr [rax - 4]
a_1941c5:
    mov dword ptr [rbx + 0x15], edx
a_1941c8:
    .byte 0xeb
    .byte (a_1941e0 - . - 1) & 0xff
a_1941ca:
    and dil, 0x20
a_1941ce:
    .byte 0x74
    .byte (a_1941e0 - . - 1) & 0xff
a_1941d0:
    or dword ptr [rbx + 0x21], 0x204
a_1941d7:
    inc rax
a_1941da:
    mov dl, byte ptr [rax - 1]
a_1941dd:
    mov byte ptr [rbx + 0x15], dl
a_1941e0:
    sub rax, rbp
a_1941e3:
    cmp al, 0xf
a_1941e5:
    mov byte ptr [rbx], al
a_1941e7:
    .byte 0x0f, 0x86
    .long a_194455 - . - 4
a_1941ed:
    or dword ptr [rbx + 0x21], 0x5000
a_1941f4:
    mov byte ptr [rbx], 0xf
a_1941f7:
    .byte 0xe9
    .long a_194455 - . - 4
a_1941fc:
    test r14b, r14b
a_1941ff:
    .byte 0x0f, 0x85
    .long a_194438 - . - 4
a_194205:
    cmp dl, 0x22
a_194208:
    .byte 0x74
    .byte (a_194220 - . - 1) & 0xff
a_19420a:
    .byte 0x77
    .byte (a_194216 - . - 1) & 0xff
a_19420c:
    cmp dl, 0x20
a_19420f:
    .byte 0x74
    .byte (a_194220 - . - 1) & 0xff
a_194211:
    cmp dl, 0x21
a_194214:
    .byte 0xeb
    .byte (a_194219 - . - 1) & 0xff
a_194216:
    cmp dl, 0x23
a_194219:
    .byte 0x74
    .byte (a_194235 - . - 1) & 0xff
a_19421b:
    .byte 0xe9
    .long a_1942a9 - . - 4
a_194220:
    cmp r9b, 4
a_194224:
    mov r8b, 3
a_194227:
    .byte 0x0f, 0x87
    .long a_194320 - . - 4
a_19422d:
    dec r9b
a_194230:
    .byte 0xe9
    .long a_194306 - . - 4
a_194235:
    sub r9d, 4
a_194239:
    mov r8b, 3
a_19423c:
    cmp r9b, 1
a_194240:
    .byte 0x0f, 0x87
    .long a_194327 - . - 4
a_194246:
    .byte 0xe9
    .long a_194320 - . - 4
a_19424b:
    test r14b, r14b
a_19424e:
    .byte 0x74
    .byte (a_194297 - . - 1) & 0xff
a_194250:
    cmp r8b, 3
a_194254:
    .byte 0x74
    .byte (a_194287 - . - 1) & 0xff
a_194256:
    mov r14d, edx
a_194259:
    lea r11, [rip + d_19508e]
a_194260:
    and r14d, 0xfffffffe
a_194264:
    lea rcx, [r11 - 0x18]
a_194268:
    cmp rcx, r11
a_19426b:
    .byte 0x74
    .byte (a_194287 - . - 1) & 0xff
a_19426d:
    cmp byte ptr [rcx], r14b
a_194270:
    .byte 0x0f, 0x85
    .long a_19442f - . - 4
a_194276:
    movzx r11d, byte ptr [rcx + 1]
a_19427b:
    mov ecx, r9d
a_19427e:
    shl r11d, cl
a_194281:
    and r11b, 0x80
a_194285:
    .byte 0x74
    .byte (a_19428e - . - 1) & 0xff
a_194287:
    or dword ptr [rbx + 0x21], 0x9000
a_19428e:
    test r12b, r12b
a_194291:
    .byte 0x0f, 0x85
    .long a_194205 - . - 4
a_194297:
    cmp dl, 0x8c
a_19429a:
    .byte 0x0f, 0x84
    .long a_194420 - . - 4
a_1942a0:
    cmp dl, 0x8e
a_1942a3:
    .byte 0x0f, 0x84
    .long a_194416 - . - 4
a_1942a9:
    cmp r8b, 3
a_1942ad:
    .byte 0x75
    .byte (a_1942f2 - . - 1) & 0xff
a_1942af:
    lea rcx, [rip + d_1950af]
a_1942b6:
    test r12b, r12b
a_1942b9:
    lea r11, [rcx + 0x2a]
a_1942bd:
    lea r12, [rcx - 0xf]
a_1942c1:
    cmove r11, rcx
a_1942c5:
    cmove rcx, r12
a_1942c9:
    cmp rcx, r11
a_1942cc:
    .byte 0x74
    .byte (a_194327 - . - 1) & 0xff
a_1942ce:
    cmp byte ptr [rcx], dl
a_1942d0:
    .byte 0x75
    .byte (a_1942ec - . - 1) & 0xff
a_1942d2:
    mov r11d, esi
a_1942d5:
    and r11b, byte ptr [rcx + 1]
a_1942d9:
    .byte 0x74
    .byte (a_194327 - . - 1) & 0xff
a_1942db:
    movzx r11d, byte ptr [rcx + 2]
a_1942e0:
    mov ecx, r9d
a_1942e3:
    shl r11d, cl
a_1942e6:
    and r11b, 0x80
a_1942ea:
    .byte 0xeb
    .byte (a_194306 - . - 1) & 0xff
a_1942ec:
    add rcx, 3
a_1942f0:
    .byte 0xeb
    .byte (a_1942c9 - . - 1) & 0xff
a_1942f2:
    test r12b, r12b
a_1942f5:
    .byte 0x74
    .byte (a_194327 - . - 1) & 0xff
a_1942f7:
    cmp dl, 0xd6
a_1942fa:
    .byte 0x74
    .byte (a_19431a - . - 1) & 0xff
a_1942fc:
    .byte 0x77
    .byte (a_19430a - . - 1) & 0xff
a_1942fe:
    cmp dl, 0x50
a_194301:
    .byte 0x74
    .byte (a_194314 - . - 1) & 0xff
a_194303:
    cmp dl, 0xc5
a_194306:
    .byte 0x74
    .byte (a_194320 - . - 1) & 0xff
a_194308:
    .byte 0xeb
    .byte (a_194327 - . - 1) & 0xff
a_19430a:
    mov ecx, edx
a_19430c:
    and ecx, 0xffffffdf
a_19430f:
    cmp cl, 0xd7
a_194312:
    .byte 0x75
    .byte (a_194327 - . - 1) & 0xff
a_194314:
    test sil, 9
a_194318:
    .byte 0xeb
    .byte (a_19431e - . - 1) & 0xff
a_19431a:
    test sil, 6
a_19431e:
    .byte 0x74
    .byte (a_194327 - . - 1) & 0xff
a_194320:
    or dword ptr [rbx + 0x21], 0x11000
a_194327:
    test byte ptr [rsp + 0xc], 6
a_19432c:
    mov cl, byte ptr [rax + 1]
a_19432f:
    .byte 0x75
    .byte (a_194343 - . - 1) & 0xff
a_194331:
    cmp dl, 0xf6
a_194334:
    .byte 0x75
    .byte (a_19433b - . - 1) & 0xff
a_194336:
    or edi, 2
a_194339:
    .byte 0xeb
    .byte (a_194343 - . - 1) & 0xff
a_19433b:
    cmp dl, 0xf7
a_19433e:
    .byte 0x75
    .byte (a_194343 - . - 1) & 0xff
a_194340:
    or edi, 0x10
a_194343:
    cmp r8b, 1
a_194347:
    mov dl, 1
a_194349:
    .byte 0x74
    .byte (a_194385 - . - 1) & 0xff
a_19434b:
    cmp r8b, 2
a_19434f:
    .byte 0x74
    .byte (a_194375 - . - 1) & 0xff
a_194351:
    xor edx, edx
a_194353:
    test r8b, r8b
a_194356:
    .byte 0x75
    .byte (a_194385 - . - 1) & 0xff
a_194358:
    test sil, 0x10
a_19435c:
    .byte 0x74
    .byte (a_194369 - . - 1) & 0xff
a_19435e:
    cmp r13b, 6
a_194362:
    sete dl
a_194365:
    add edx, edx
a_194367:
    .byte 0xeb
    .byte (a_194385 - . - 1) & 0xff
a_194369:
    cmp r13b, 5
a_19436d:
    sete dl
a_194370:
    shl edx, 2
a_194373:
    .byte 0xeb
    .byte (a_194385 - . - 1) & 0xff
a_194375:
    mov edx, esi
a_194377:
    and edx, 0x10
a_19437a:
    cmp dl, 1
a_19437d:
    sbb edx, edx
a_19437f:
    and edx, 2
a_194382:
    add edx, 2
a_194385:
    cmp r8b, 3
a_194389:
    .byte 0x74
    .byte (a_194391 - . - 1) & 0xff
a_19438b:
    cmp r13b, 4
a_19438f:
    .byte 0x74
    .byte (a_194397 - . - 1) & 0xff
a_194391:
    add rax, 2
a_194395:
    .byte 0xeb
    .byte (a_1943ce - . - 1) & 0xff
a_194397:
    mov r9d, ecx
a_19439a:
    mov byte ptr [rbx + 0x11], cl
a_19439d:
    shr r9b, 6
a_1943a1:
    or dword ptr [rbx + 0x21], 2
a_1943a5:
    add rax, 3
a_1943a9:
    mov byte ptr [rbx + 0x12], r9b
a_1943ad:
    mov r9d, ecx
a_1943b0:
    shr r9w, 3
a_1943b5:
    and ecx, 7
a_1943b8:
    and r9d, 7
a_1943bc:
    cmp cl, 5
a_1943bf:
    mov byte ptr [rbx + 0x13], r9b
a_1943c3:
    mov byte ptr [rbx + 0x14], cl
a_1943c6:
    .byte 0x75
    .byte (a_1943ce - . - 1) & 0xff
a_1943c8:
    and r8b, 1
a_1943cc:
    .byte 0x74
    .byte (a_1943fa - . - 1) & 0xff
a_1943ce:
    cmp dl, 2
a_1943d1:
    .byte 0x74
    .byte (a_1943e9 - . - 1) & 0xff
a_1943d3:
    cmp dl, 4
a_1943d6:
    .byte 0x74
    .byte (a_1943fa - . - 1) & 0xff
a_1943d8:
    cmp dl, 1
a_1943db:
    .byte 0x75
    .byte (a_194409 - . - 1) & 0xff
a_1943dd:
    or dword ptr [rbx + 0x21], 0x40
a_1943e1:
    mov cl, byte ptr [rax - 1]
a_1943e4:
    mov byte ptr [rbx + 0x1d], cl
a_1943e7:
    .byte 0xeb
    .byte (a_194409 - . - 1) & 0xff
a_1943e9:
    mov cx, word ptr [rax - 1]
a_1943ed:
    or dword ptr [rbx + 0x21], 0x80
a_1943f4:
    mov word ptr [rbx + 0x1d], cx
a_1943f8:
    .byte 0xeb
    .byte (a_194409 - . - 1) & 0xff
a_1943fa:
    or dword ptr [rbx + 0x21], 0x100
a_194401:
    mov edx, dword ptr [rax - 1]
a_194404:
    mov dword ptr [rbx + 0x1d], edx
a_194407:
    mov dl, 4
a_194409:
    movzx edx, dl
a_19440c:
    lea rax, [rax + rdx - 1]
a_194411:
    .byte 0xe9
    .long a_19412a - . - 4
a_194416:
    cmp r9b, 1
a_19441a:
    .byte 0x0f, 0x84
    .long a_194320 - . - 4
a_194420:
    cmp r9b, 5
a_194424:
    .byte 0x0f, 0x86
    .long a_194327 - . - 4
a_19442a:
    .byte 0xe9
    .long a_194320 - . - 4
a_19442f:
    add rcx, 2
a_194433:
    .byte 0xe9
    .long a_194268 - . - 4
a_194438:
    cmp r8b, 3
a_19443c:
    .byte 0x0f, 0x84
    .long a_194287 - . - 4
a_194442:
    lea r11, [rip + d_1950a0]
a_194449:
    mov r14d, edx
a_19444c:
    lea rcx, [r11 - 0x12]
a_194450:
    .byte 0xe9
    .long a_194268 - . - 4
a_194455:
    movzx eax, byte ptr [rbx]
a_194458:
    add rsp, 0x18
a_19445c:
    pop rbx
a_19445d:
    pop rbp
a_19445e:
    pop r12
a_194460:
    pop r13
a_194462:
    pop r14
a_194464:
    pop r15
a_194466:
    ret
