section .data
    header  db 'Student Marks Management System', 10, 10
    hdr_len equ $ - header

    totmsg  db ' Total: '
    tot_len equ $ - totmsg

    avgmsg  db ' Average: '
    avg_len equ $ - avgmsg

    grdmsg  db ' Grade: '
    grd_len equ $ - grdmsg

    newline db 10

    names   db 'Aqib      '
            db 'Ali       '
            db 'Ahmed     '
            db 'Sara      '
            db 'Fatima    '

    marks   db 85,78,92
            db 70,65,80
            db 90,88,95
            db 60,55,70
            db 45,50,40

section .bss
    numbuf  resb 12
    grade   resb 1

section .text
    global _start

_start:
    ; Header print karein
    mov eax, 4
    mov ebx, 1
    mov ecx, header
    mov edx, hdr_len
    int 80h

    mov edi, 0              ; Student index i = 0

student_loop:
    ; Student ka naam print karein (10 characters)
    mov eax, edi
    imul eax, 10
    lea ecx, [names + eax]
    mov eax, 4
    mov ebx, 1
    mov edx, 10
    int 80h

    ; 3 subjects ke marks ka total nikalein
    mov eax, edi
    imul eax, 3
    movzx ebx, byte [marks + eax]
    movzx ecx, byte [marks + eax + 1]
    add ebx, ecx
    movzx ecx, byte [marks + eax + 2]
    add ebx, ecx
    mov esi, ebx            ; esi mein total mehfooz karein

    ; " Total: " print karein
    mov eax, 4
    mov ebx, 1
    mov ecx, totmsg
    mov edx, tot_len
    int 80h

    ; Total number print karein
    mov eax, esi
    call print_num

    ; Average calculate karein (Total / 3)
    mov eax, esi
    xor edx, edx
    mov ecx, 3
    div ecx
    mov ebp, eax            ; ebp mein average mehfooz karein

    ; " Average: " print karein
    mov eax, 4
    mov ebx, 1
    mov ecx, avgmsg
    mov edx, avg_len
    int 80h

    ; Average number print karein
    mov eax, ebp
    call print_num

    ; " Grade: " print karein
    mov eax, 4
    mov ebx, 1
    mov ecx, grdmsg
    mov edx, grd_len
    int 80h

    ; Grade check karein
    cmp ebp, 80
    jae grade_a
    cmp ebp, 70
    jae grade_b
    cmp ebp, 60
    jae grade_c
    mov byte [grade], 'F'
    jmp show_grade

grade_a:
    mov byte [grade], 'A'
    jmp show_grade
grade_b:
    mov byte [grade], 'B'
    jmp show_grade
grade_c:
    mov byte [grade], 'C'

show_grade:
    mov eax, 4
    mov ebx, 1
    mov ecx, grade
    mov edx, 1
    int 80h

    ; New line print karein
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 80h

    inc edi
    cmp edi, 5
    jl student_loop

    ; Program exit
    mov eax, 1
    xor ebx, ebx
    int 80h

; Number print karne ka function (EAX mein number)
print_num:
    mov ecx, numbuf + 11
    mov byte [ecx], 0
    mov ebx, 10
.div_loop:
    xor edx, edx
    div ebx
    add dl, '0'
    dec ecx
    mov [ecx], dl
    test eax, eax
    jnz .div_loop

    mov edx, numbuf + 11
    sub edx, ecx
    mov eax, 4
    mov ebx, 1
    int 80h
    ret
    
