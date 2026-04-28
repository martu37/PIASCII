.8086
.model small
.stack 100h
.data

    titulo_op2_1 db "    ____  _                 ",0dh,0ah,24h
    titulo_op2_2 db "   / __ \(_)___ _____  ____ ",0dh,0ah,24h
    titulo_op2_3 db "  / /_/ / / __ `/ __ \/ __ \",0dh,0ah,24h
    titulo_op2_4 db " / ____/ / /_/ / / / / /_/ /",0dh,0ah,24h
    titulo_op2_5 db "/_/   /_/\__,_/_/ /_/\____/ ",0dh,0ah,24h
    titulo_op2_6 db "                            ",0dh,0ah,24h

    cartelito db "Este es un pianito", 0dh,0ah,24h
    cartelito2 db "Presione 'esc' para terminar el programa",0dh,0ah,24h

    notas1 db "     C#(s)     D#(d)          F#(g)     G#(h)    A#(j)",0dh,0ah,24h
    notas2 db "C(z)      D(x)      E(c)  F(v)      G(b)     A(n)      B(m)",0dh,0ah,24h

    press_z db "C(z)",0dh,0ah,24h
    press_s db "C#(s)",0dh,0ah,24h
    press_x db "D(x)",0dh,0ah,24h
    press_d db "D#(d)",0dh,0ah,24h
    press_c db "E(c)",0dh,0ah,24h
    press_v db "F(v)",0dh,0ah,24h
    press_g db "F#(g)",0dh,0ah,24h
    press_b db "G(b)",0dh,0ah,24h
    press_h db "G#(h)",0dh,0ah,24h
    press_n db "A(n)",0dh,0ah,24h
    press_j db "A#(j)",0dh,0ah,24h
    press_m db "B(m)",0dh,0ah,24h

    cartelito3 db "",0dh,0ah,24h
    
    texto_pantalla db "Para minimelodia presiona 1...",0dh,0ah,24h

    indice dw 0
    indiceCursor db 16h


    tiempo1 dw 5
    tiempo2 dw 25

.code
main proc
    mov ax, @data
    mov ds, ax

    call limpia_pantalla

    call modo_video

    call espera

    mov ah, 0               ;Vuelve a modo texto
    mov al, 2
    int 10h


    mov ax, 4c00h
    int 21h
main endp

modo_video proc
    push ax

    mov ah, 00
    mov al, 78h
    int 10h

    pop ax

    ret
modo_video endp

limpia_pantalla proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    xor al, al
    xor cx, cx
    mov bh, 07h
    mov dx, 184fh
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax

    ret
limpia_pantalla endp

imprime_titulo proc
    push ax
    push bx
    push cx
    push dx


    ;"pinta" donde se va el titulo
    mov ah, 06h
    mov al, 00h
    mov cx, 0000h 
    mov dx, 074fh
    mov bh, 0ah
    int 10h

    ;dh fila
    ;dl columna
    mov dh, 02h
    mov dl, 18h
    call cursor
    lea dx, titulo_op2_1
    call imprimir

    mov dh, 03h
    mov dl, 18h
    call cursor
    lea dx, titulo_op2_2
    call imprimir

    mov dh, 04h
    mov dl, 18h
    call cursor
    lea dx, titulo_op2_3
    call imprimir

    mov dh, 05h
    mov dl, 18h
    call cursor
    lea dx, titulo_op2_4
    call imprimir

    mov dh, 06h
    mov dl, 18h
    call cursor
    lea dx, titulo_op2_5
    call imprimir

    mov dh, 07h
    mov dl, 18h
    call cursor
    lea dx, titulo_op2_6
    call imprimir

    mov dh, 08h
    mov dl, 1ch
    call cursor
    lea dx, cartelito
    call imprimir

    ; pinta el cartelito 2 rojo
    mov ah, 06h
    mov al, 00h
    mov cx, 0900h 
    mov dx, 094fh
    mov bh, 04h
    int 10h

    mov dh, 09h
    mov dl, 12h
    call cursor
    lea dx, cartelito2
    call imprimir

    mov ah, 06h
    mov al, 00h
    mov cx, 0a00h 
    mov dx, 0c4fh
    mov bh, 05h
    int 10h

    mov dh, 0bh
    mov dl, 07h
    call cursor
    lea dx, notas1
    call imprimir

    mov dh, 0ch
    mov dl, 07h
    call cursor
    lea dx, notas2
    call imprimir

    pop dx
    pop cx
    pop bx
    pop ax

    ret
imprime_titulo endp

cursor proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 02h
    mov bh, 00
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax

    ret
cursor endp

;Esta función espera a que el usuario presione una de las teclas para proseguir con las instrucciones
;dependiendo de la tecla, se llama a las subrutinas correspondientes
;cuando se presiona una nota, se deben pasar los siguientes parámetros
;para "pintar" la nota que se presionó se pasa cx y dx que definen las filas y columnas de inicio
;y final para pintar. Para imprimir en esos colores el texto correspondiente se carga en dx 
espera proc
    push ax

esperando:
    call imprime_titulo
    mov ah, 8
    int 21h
    cmp al, 'z'
    je notaDO
    cmp al, 's'
    je notaDOs
    cmp al, 'x'
    je notaRE
    cmp al, 'd'
    je notaREs
    cmp al, 'c'
    je notaMI
    cmp al, 'v'
    je notaFA
    cmp al, 'g'
    je notaFAs
    cmp al, 'b'
    je notaSOL
    cmp al, 'h'
    je notaSOLs
    cmp al, 'n'
    je notaLA
    cmp al, 'j'
    je notaLAs
    cmp al, 'm'
    je notaSI
    cmp al, '1'
    je melo1
    cmp al, 1bh
    je finesperando
    jmp esperando

notaDO:
    call pinta_notaC
    jmp esperando
notaDOs:
    call pinta_notaCs
    jmp esperando
notaRE:
    call pinta_notaD
    jmp esperando
notaREs:
    call pinta_notaDs
    jmp esperando

notaMI:
    call pinta_notaE
    jmp esperando
notaFA:
    call pinta_notaF
    jmp esperando
notaFAs:
    call pinta_notaFs
    jmp esperando
notaSOL:
    call pinta_notaG
    jmp esperando
notaSOLs:
    call pinta_notaGs
    jmp esperando
notaLA:
    call pinta_notaA
    jmp esperando
notaLAs:
    call pinta_notaAs
    jmp esperando
notaSI:
    call pinta_notaB
    jmp esperando
melo1:
	call melodia1
	jmp esperando
finesperando:

    pop ax

    ret

espera endp


pinta_notaC proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0c07h 
    mov dx, 0c0ah
    mov bh, 71h
    int 10h

    mov dh, 0ch
    mov dl, 07h
    call cursor
    lea dx, press_z
    call imprimir

    call borel

    mov bx, 523
    call Bocina


    pop dx
    pop cx
    pop bx
    pop ax


    ret
pinta_notaC endp

pinta_notaCs proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0b0ch 
    mov dx, 0b10h
    mov bh, 71h
    int 10h

    mov dh, 0bh
    mov dl, 0ch
    call cursor
    lea dx, press_s
    call imprimir

    call borel

    mov bx, 554
    call Bocina



    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaCs endp

pinta_notaD proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0c11h 
    mov dx, 0c14h
    mov bh, 71h
    int 10h

    mov dh, 0ch
    mov dl, 11h
    call cursor
    lea dx, press_x
    call imprimir

    call borel

    mov bx, 587
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaD endp

pinta_notaDs proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0b16h 
    mov dx, 0b1ah
    mov bh, 71h
    int 10h

    mov dh, 0bh
    mov dl, 16h
    call cursor
    lea dx, press_d
    call imprimir

    call borel

    mov bx, 622
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaDs endp

pinta_notaE proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0c1bh 
    mov dx, 0c1eh
    mov bh, 71h
    int 10h

    mov dh, 0ch
    mov dl, 1bh
    call cursor
    lea dx, press_c
    call imprimir

    call borel

    mov bx, 659
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaE endp

pinta_notaF proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0c21h 
    mov dx, 0c24h
    mov bh, 71h
    int 10h

    mov dh, 0ch
    mov dl, 21h
    call cursor
    lea dx, press_v
    call imprimir

    call borel

    mov bx, 698
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaF endp

pinta_notaFs proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0b25h 
    mov dx, 0b29h
    mov bh, 71h
    int 10h

    mov dh, 0bh
    mov dl, 25h
    call cursor
    lea dx, press_g
    call imprimir

    call borel

    mov bx, 740
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaFs endp

pinta_notaG proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0c2bh 
    mov dx, 0c2eh
    mov bh, 71h
    int 10h

    mov dh, 0ch
    mov dl, 2bh
    call cursor
    lea dx, press_b
    call imprimir

    call borel

    mov bx, 784
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaG endp

pinta_notaGs proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0b2fh 
    mov dx, 0b33h
    mov bh, 71h
    int 10h

    mov dh, 0bh
    mov dl, 2fh
    call cursor
    lea dx, press_h
    call imprimir

    call borel

    mov bx, 830
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaGs endp

pinta_notaA proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0c34h 
    mov dx, 0c37h
    mov bh, 71h
    int 10h

    mov dh, 0ch
    mov dl, 34h
    call cursor
    lea dx, press_n
    call imprimir

    call borel

    mov bx, 880
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaA endp

pinta_notaAs proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0b38h 
    mov dx, 0b3ch
    mov bh, 71h
    int 10h

    mov dh, 0bh
    mov dl, 38h
    call cursor
    lea dx, press_j
    call imprimir

    call borel

    mov bx, 923
    call Bocina 

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaAs endp

pinta_notaB proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 06h
    mov al, 00h
    mov cx, 0c3eh 
    mov dx, 0c41h
    mov bh, 71h
    int 10h

    mov dh, 0ch
    mov dl, 3eh
    call cursor
    lea dx, press_m
    call imprimir

    call borel

    mov bx, 988
    call Bocina

    pop dx
    pop cx
    pop bx
    pop ax

    ret
pinta_notaB endp

imprimir proc
    push ax

    mov ah, 9
    int 21h

    pop ax

    ret
imprimir endp

delay_segundos proc
    push ax
    push bx
    push cx
    push dx

    mov bx,0300h
    mov ax,3E8h
    mul bx
    mov cx,dx
    mov dx,ax
    mov ah,86h
    int 15h


    pop dx
    pop cx
    pop bx
    pop ax
    ret
delay_segundos endp

BocinaOn proc
    in al, 61h              ;Lee puerto 61h
    or al, 11b              ;configura bits 0 y 1 para activar el altavoz (1100b)
    out 61h, al             ;escribe de vuelta en el puerto 61h

    ret
BocinaOn endp

BocinaOff proc
    in al, 61h              ;lee puerto 61h
    and al, 11111100b       ;apaga bits 0 y 1 para desactivar el altavoz
    out 61h, al             ;escribe de vuelta en el puerto 61h

    ret
BocinaOff endp

Ajustar proc                ; ajusta el parlante con la nota o frecuencia
    push bp

    mov bp, sp              ;apunta bp al stack actual
    mov dx, 18
    mov ax, 13353
    mov bx, [bp + 4]        ;obtiene el parámetro de frecuencia de la pila
    div bx
    mov bx, ax
    mov al, 0b6h            ;comando para el temporizador del sistema
    out 43h, al
;envia al puerto la frecuencia dividido en dos bytes
    mov ax, bx              ;frecuencia ajustada
    out 42h, al
    mov al, ah
    out 42h, al


    pop bp

    ret
Ajustar endp

Suena proc
    call BocinaOn

    mov ax, 40h
    mov es, ax
    mov dx, es:[006eh]
    mov ax, es:[006ch]
    add ax, 5 					;esta variable controla la duración de la nota
    adc dx, 0

clic:
    cmp dx, es:[006eh]
    jb fini
    ja clic
    cmp ax, es:[006ch]
    ja clic
fini:
    call BocinaOff

    ret
Suena endp

Bocina proc
    push bx

    mov ax, bx

    push ax

    call Ajustar

    pop ax
    pop bx

    call Suena

    ret
Bocina endp

borel proc
    push ax
    push bx
    push dx

    mov bx, [indice]   ; Carga el valor actual de indice en bx

    cmp texto_pantalla[bx], 24h
    je nohacemas       ; Salta si encontramos el carácter 24h

    ; Mueve el cursor a la posición indicada por indiceCursor
    mov ah, 02h
    mov dh, 13h
    mov dl, [indiceCursor]
    mov bh, 00h
    int 10h

    inc indiceCursor   ; Incrementa indiceCursor para la próxima posición

    ; Muestra el carácter en la posición actual de texto_pantalla
    mov bx, [indice]   ; Carga nuevamente el valor actual de indice en bx
    mov dl, texto_pantalla[bx]
    mov ah, 2
    int 21h

    inc bx             ; Incrementa bx para avanzar a la próxima posición de texto_pantalla
    mov [indice], bx   ; Actualiza indice con el nuevo valor de bx

nohacemas:
    pop dx
    pop bx
    pop ax

    ret
borel endp


melodia1 proc
	push ax
    push bx
    push dx

    mov bx, 311			;D
    call Bocinatiempo1

    mov bx, 466			;As
    call Bocinatiempo1

    mov bx, 494			;B
    call Bocinatiempo1

    mov bx, 370			;Fs
    call Bocinatiempo1

    mov bx, 330			;E
    call Bocinatiempo1

    mov bx, 370			;Fs
    call Bocinatiempo2

    call delay_segundos

    mov bx, 311
    call Bocinatiempo1

    mov bx, 466
    call Bocinatiempo1

    mov bx, 494
    call Bocinatiempo1

    mov bx, 370
    call Bocinatiempo1

    mov bx, 330
    call Bocinatiempo1

    mov bx, 311
    call Bocinatiempo2

    call delay_segundos

    mov bx, 311
    call Bocinatiempo1

    mov bx, 466
    call Bocinatiempo1

    mov bx, 494
    call Bocinatiempo1

    mov bx, 370
    call Bocinatiempo1

    mov bx, 311
    call Bocinatiempo1

    mov bx, 415
    call Bocinatiempo2

    call delay_segundos

    mov bx, 311			;Ds
    call Bocinatiempo1

    mov bx, 330
    call Bocinatiempo1

    mov bx, 370
    call Bocinatiempo1

    mov bx, 330
    call Bocinatiempo1

    mov bx, 311
    call Bocinatiempo1

    mov bx, 370
    call Bocinatiempo2


	pop dx
    pop bx
    pop ax

    ret
melodia1 endp

;aca van las funciones conectadas al control de melodias en los altavoces

SuenaTiempo1 proc
    call BocinaOn

    mov ax, 40h
    mov es, ax
    mov dx, es:[006eh]
    mov ax, es:[006ch]
    add ax, [tiempo1] 					;esta variable controla la duración de la nota
    adc dx, 0

click:
    cmp dx, es:[006eh]
    jb finis
    ja click
    cmp ax, es:[006ch]
    ja click
finis:
    call BocinaOff

    ret
SuenaTiempo1 endp

Bocinatiempo1 proc
    push bx

    mov ax, bx

    push ax

    call Ajustar

    pop ax
    pop bx

    call SuenaTiempo1

    ret
Bocinatiempo1 endp


SuenaTiempo2 proc
    call BocinaOn

    mov ax, 40h
    mov es, ax
    mov dx, es:[006eh]
    mov ax, es:[006ch]
    add ax, [tiempo2] 					;esta variable controla la duración de la nota
    adc dx, 0

clicka:
    cmp dx, es:[006eh]
    jb finisa
    ja clicka
    cmp ax, es:[006ch]
    ja clicka
finisa:
    call BocinaOff

    ret
SuenaTiempo2 endp

Bocinatiempo2 proc
    push bx

    mov ax, bx

    push ax

    call Ajustar

    pop ax
    pop bx

    call SuenaTiempo2

    ret
Bocinatiempo2 endp





end main