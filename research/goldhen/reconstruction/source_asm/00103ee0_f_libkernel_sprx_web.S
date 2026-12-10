/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103ee0, "ax"
    .globl f_libkernel_sprx_web
f_libkernel_sprx_web:
    .globl a_103ee0
a_103ee0:
    endbr64
a_103ee4:
    push r15
a_103ee6:
    push r14
a_103ee8:
    push r13
a_103eea:
    push r12
a_103eec:
    push rbp
a_103eed:
    push rbx
a_103eee:
    sub rsp, 0x248
a_103ef5:
    mov eax, dword ptr [rip + d_18bf54]
a_103efb:
    mov qword ptr [rsp + 0x18], rsi
a_103f00:
    mov byte ptr [rsp + 0x14], dl
a_103f04:
    mov rcx, rsi
a_103f07:
    lea rsi, [rsp + 0x28]
a_103f0c:
    mov qword ptr [rsp + 0x28], 0
a_103f15:
    lea r14d, [rax + 0x3fff]
a_103f1c:
    mov qword ptr [rsp + 0x30], 0
a_103f25:
    and r14d, 0xffffc000
a_103f2c:
    mov qword ptr [rsp + 0x38], 0
a_103f35:
    movsxd r14, r14d
a_103f38:
    mov qword ptr [rsp + 0x40], 0
a_103f41:
    mov rdx, r14
a_103f44:
    mov qword ptr [rsp + 0x48], 0
a_103f4d:
    mov rbp, rdi
a_103f50:
    call a_103d45
a_103f55:
    test eax, eax
a_103f57:
    mov r12d, eax
a_103f5a:
    .byte 0x0f, 0x85
    .long a_1042f2 - . - 4
a_103f60:
    mov rcx, qword ptr [rsp + 0x18]
a_103f65:
    lea rsi, [rsp + 0x30]
a_103f6a:
    mov edx, 0x80000
a_103f6f:
    mov rdi, rbp
a_103f72:
    call a_103d45
a_103f77:
    test eax, eax
a_103f79:
    mov r12d, eax
a_103f7c:
    .byte 0x0f, 0x85
    .long a_1042f2 - . - 4
a_103f82:
    mov rbx, qword ptr [rsp + 0x28]
a_103f87:
    lea r13, [rsp + 0x48]
a_103f8c:
    movsxd rdx, dword ptr [rip + d_18bf54]
a_103f93:
    mov r8, r13
a_103f96:
    lea rcx, [rip + d_18be24]
a_103f9d:
    mov rdi, rbp
a_103fa0:
    mov rsi, rbx
a_103fa3:
    call a_103d36
a_103fa8:
    test eax, eax
a_103faa:
    mov r12d, eax
a_103fad:
    .byte 0x0f, 0x85
    .long a_1042f2 - . - 4
a_103fb3:
    mov rax, qword ptr [rbp + 0x10]
a_103fb7:
    lea rdx, [rsp + 0x40]
a_103fbc:
    lea rsi, [rsp + 0x38]
a_103fc1:
    mov rdi, rbp
a_103fc4:
    mov qword ptr [rsp + 8], rax
a_103fc9:
    call a_1039ef
a_103fce:
    test eax, eax
a_103fd0:
    mov r12d, eax
a_103fd3:
    .byte 0x0f, 0x85
    .long a_1042f2 - . - 4
a_103fd9:
    mov r15, qword ptr [rsp + 0x38]
a_103fde:
    test r15, r15
a_103fe1:
    .byte 0x0f, 0x84
    .long a_1042e7 - . - 4
a_103fe7:
    xor eax, eax
a_103fe9:
    mov qword ptr [rsp + 0x50], 0
a_103ff2:
    mov qword ptr [rsp + 0x58], 0
a_103ffb:
    mov qword ptr [rsp + 0x60], 0
a_104004:
    mov qword ptr [rsp + 0x68], 0
a_10400d:
    mov qword ptr [rsp + 0x70], 0
a_104016:
    call a_113620
a_10401b:
    lea rdi, [rsp + 0x78]
a_104020:
    movzx esi, ax
a_104023:
    call a_105ffe
a_104028:
    mov qword ptr [rsp], 0
a_104030:
    mov rax, qword ptr [rsp]
a_104034:
    cmp qword ptr [rsp + 0x40], rax
a_104039:
    .byte 0x0f, 0x86
    .long a_104186 - . - 4
a_10403f:
    cmp word ptr [r15 + 0x38], 5
a_104045:
    .byte 0x0f, 0x85
    .long a_104179 - . - 4
a_10404b:
    mov edx, 0x12
a_104050:
    lea rsi, [rip + d_19aefb]
a_104057:
    mov rdi, r15
a_10405a:
    call qword ptr [rip + 0x98900]
a_104060:
    test eax, eax
a_104062:
    .byte 0x75
    .byte (a_1040ad - . - 1) & 0xff
a_104064:
    mov rax, qword ptr [r15 + 0x20]
a_104068:
    mov edx, dword ptr [rsp + 0x214]
a_10406f:
    add rdx, rax
a_104072:
    mov qword ptr [rsp + 0x50], rdx
a_104077:
    mov edx, dword ptr [rsp + 0x220]
a_10407e:
    add rdx, rax
a_104081:
    mov qword ptr [rsp + 0x58], rdx
a_104086:
    mov edx, dword ptr [rsp + 0x22c]
a_10408d:
    add rdx, rax
a_104090:
    mov qword ptr [rsp + 0x60], rdx
a_104095:
    mov edx, dword ptr [rsp + 0x238]
a_10409c:
    add rdx, rax
a_10409f:
    mov qword ptr [rsp + 0x68], rdx
a_1040a4:
    mov edx, dword ptr [rsp + 0x208]
a_1040ab:
    .byte 0xeb
    .byte (a_10410d - . - 1) & 0xff
a_1040ad:
    mov edx, 0x12
a_1040b2:
    lea rsi, [rip + d_19af0e]
a_1040b9:
    mov rdi, r15
a_1040bc:
    call qword ptr [rip + 0x9889e]
a_1040c2:
    test eax, eax
a_1040c4:
    .byte 0x75
    .byte (a_104117 - . - 1) & 0xff
a_1040c6:
    mov rax, qword ptr [r15 + 0x20]
a_1040ca:
    mov edx, dword ptr [rsp + 0x210]
a_1040d1:
    add rdx, rax
a_1040d4:
    mov qword ptr [rsp + 0x50], rdx
a_1040d9:
    mov edx, dword ptr [rsp + 0x21c]
a_1040e0:
    add rdx, rax
a_1040e3:
    mov qword ptr [rsp + 0x58], rdx
a_1040e8:
    mov edx, dword ptr [rsp + 0x228]
a_1040ef:
    add rdx, rax
a_1040f2:
    mov qword ptr [rsp + 0x60], rdx
a_1040f7:
    mov edx, dword ptr [rsp + 0x234]
a_1040fe:
    add rdx, rax
a_104101:
    mov qword ptr [rsp + 0x68], rdx
a_104106:
    mov edx, dword ptr [rsp + 0x204]
a_10410d:
    add rax, rdx
a_104110:
    mov qword ptr [rsp + 0x70], rax
a_104115:
    .byte 0xeb
    .byte (a_104186 - . - 1) & 0xff
a_104117:
    mov edx, 0xe
a_10411c:
    lea rsi, [rip + d_19af21]
a_104123:
    mov rdi, r15
a_104126:
    call qword ptr [rip + 0x98834]
a_10412c:
    test eax, eax
a_10412e:
    .byte 0x75
    .byte (a_104179 - . - 1) & 0xff
a_104130:
    mov rax, qword ptr [r15 + 0x20]
a_104134:
    mov edx, dword ptr [rsp + 0x20c]
a_10413b:
    add rdx, rax
a_10413e:
    mov qword ptr [rsp + 0x50], rdx
a_104143:
    mov edx, dword ptr [rsp + 0x218]
a_10414a:
    add rdx, rax
a_10414d:
    mov qword ptr [rsp + 0x58], rdx
a_104152:
    mov edx, dword ptr [rsp + 0x224]
a_104159:
    add rdx, rax
a_10415c:
    mov qword ptr [rsp + 0x60], rdx
a_104161:
    mov edx, dword ptr [rsp + 0x230]
a_104168:
    add rdx, rax
a_10416b:
    mov qword ptr [rsp + 0x68], rdx
a_104170:
    mov edx, dword ptr [rsp + 0x200]
a_104177:
    .byte 0xeb
    .byte (a_10410d - . - 1) & 0xff
a_104179:
    inc qword ptr [rsp]
a_10417d:
    add r15, 0x3a
a_104181:
    .byte 0xe9
    .long a_104030 - . - 4
a_104186:
    cmp qword ptr [rsp + 0x50], 0
a_10418c:
    .byte 0x0f, 0x84
    .long a_1042f2 - . - 4
a_104192:
    lea rcx, [rsp + 0x18]
a_104197:
    lea rsi, [rbx + 0xe]
a_10419b:
    mov r8, r13
a_10419e:
    mov edx, 8
a_1041a3:
    mov rdi, rbp
a_1041a6:
    call a_103d36
a_1041ab:
    test eax, eax
a_1041ad:
    .byte 0x0f, 0x85
    .long a_1042ef - . - 4
a_1041b3:
    cmp byte ptr [rsp + 0x14], 1
a_1041b8:
    .byte 0x74
    .byte (a_1041dd - . - 1) & 0xff
a_1041ba:
    lea rcx, [rsp + 0x50]
a_1041bf:
    lea rsi, [rbx + 0x16]
a_1041c3:
    mov r8, r13
a_1041c6:
    mov edx, 8
a_1041cb:
    mov rdi, rbp
a_1041ce:
    call a_103d36
a_1041d3:
    test eax, eax
a_1041d5:
    .byte 0x0f, 0x85
    .long a_1042ef - . - 4
a_1041db:
    .byte 0xeb
    .byte (a_1041ff - . - 1) & 0xff
a_1041dd:
    lea rcx, [rsp + 0x14]
a_1041e2:
    lea rsi, [rbx + 0xd]
a_1041e6:
    mov r8, r13
a_1041e9:
    mov edx, 1
a_1041ee:
    mov rdi, rbp
a_1041f1:
    call a_103d36
a_1041f6:
    test eax, eax
a_1041f8:
    .byte 0x74
    .byte (a_1041ba - . - 1) & 0xff
a_1041fa:
    .byte 0xe9
    .long a_1042ef - . - 4
a_1041ff:
    lea rcx, [rsp + 0x58]
a_104204:
    lea rsi, [rbx + 0x1e]
a_104208:
    mov r8, r13
a_10420b:
    mov edx, 8
a_104210:
    mov rdi, rbp
a_104213:
    mov r15, qword ptr [rsp + 0x30]
a_104218:
    call a_103d36
a_10421d:
    test eax, eax
a_10421f:
    .byte 0x0f, 0x85
    .long a_1042ef - . - 4
a_104225:
    lea rcx, [rsp + 0x60]
a_10422a:
    lea rsi, [rbx + 0x26]
a_10422e:
    mov r8, r13
a_104231:
    mov edx, 8
a_104236:
    mov rdi, rbp
a_104239:
    call a_103d36
a_10423e:
    test eax, eax
a_104240:
    .byte 0x0f, 0x85
    .long a_1042ef - . - 4
a_104246:
    lea rcx, [rsp + 0x68]
a_10424b:
    lea rsi, [rbx + 0x2e]
a_10424f:
    mov r8, r13
a_104252:
    mov edx, 8
a_104257:
    mov rdi, rbp
a_10425a:
    call a_103d36
a_10425f:
    test eax, eax
a_104261:
    .byte 0x0f, 0x85
    .long a_1042ef - . - 4
a_104267:
    lea rcx, [rsp + 0x70]
a_10426c:
    lea rsi, [rbx + 0x36]
a_104270:
    mov r8, r13
a_104273:
    mov edx, 8
a_104278:
    mov rdi, rbp
a_10427b:
    call a_103d36
a_104280:
    test eax, eax
a_104282:
    .byte 0x75
    .byte (a_1042ef - . - 1) & 0xff
a_104284:
    mov rdx, qword ptr [rip + d_18be28]
a_10428b:
    push rax
a_10428c:
    push 0
a_10428e:
    push 0
a_104290:
    push 0
a_104292:
    push 0
a_104294:
    push 0
a_104296:
    mov rdi, qword ptr [rsp + 0x38]
a_10429b:
    add rdx, rbx
a_10429e:
    xor ecx, ecx
a_1042a0:
    xor esi, esi
a_1042a2:
    mov r9d, 0x80000
a_1042a8:
    mov r8, r15
a_1042ab:
    call qword ptr [rip + 0x9868f]
a_1042b1:
    add rsp, 0x30
a_1042b5:
    test eax, eax
a_1042b7:
    .byte 0x75
    .byte (a_1042ef - . - 1) & 0xff
a_1042b9:
    mov byte ptr [rsp + 0x27], 0
a_1042be:
    lea r15, [rsp + 0x27]
a_1042c3:
    lea rsi, [rbx + 0xc]
a_1042c7:
    mov r8, r13
a_1042ca:
    mov rcx, r15
a_1042cd:
    mov edx, 1
a_1042d2:
    mov rdi, rbp
a_1042d5:
    call a_103d2a
a_1042da:
    test eax, eax
a_1042dc:
    .byte 0x75
    .byte (a_1042ef - . - 1) & 0xff
a_1042de:
    cmp byte ptr [rsp + 0x27], 0
a_1042e3:
    .byte 0x74
    .byte (a_1042c3 - . - 1) & 0xff
a_1042e5:
    .byte 0xeb
    .byte (a_1042f2 - . - 1) & 0xff
a_1042e7:
    mov r12d, 1
a_1042ed:
    .byte 0xeb
    .byte (a_1042f2 - . - 1) & 0xff
a_1042ef:
    mov r12d, eax
a_1042f2:
    mov rdi, qword ptr [rsp + 0x38]
a_1042f7:
    test rdi, rdi
a_1042fa:
    .byte 0x74
    .byte (a_104309 - . - 1) & 0xff
a_1042fc:
    mov rsi, qword ptr [rip + 0x984a5]
a_104303:
    call qword ptr [rip + 0x9866f]
a_104309:
    mov rsi, qword ptr [rsp + 0x28]
a_10430e:
    test rsi, rsi
a_104311:
    .byte 0x74
    .byte (a_10431e - . - 1) & 0xff
a_104313:
    mov rdx, r14
a_104316:
    mov rdi, rbp
a_104319:
    call a_103e16
a_10431e:
    mov rsi, qword ptr [rsp + 0x30]
a_104323:
    test rsi, rsi
a_104326:
    .byte 0x74
    .byte (a_104335 - . - 1) & 0xff
a_104328:
    mov edx, 0x80000
a_10432d:
    mov rdi, rbp
a_104330:
    call a_103e16
a_104335:
    add rsp, 0x248
a_10433c:
    mov eax, r12d
a_10433f:
    pop rbx
a_104340:
    pop rbp
a_104341:
    pop r12
a_104343:
    pop r13
a_104345:
    pop r14
a_104347:
    pop r15
a_104349:
    ret
