[org 0x0100]
jmp start
is_Up db 0  ;0 means screen is already scrolled up
sudoko: db 'SUDOKU',0
score: db 'Score:0',0 ; Define the score variable
score_value: dw 0
; Define the score increment variable
score_increment: dw 10
; Define the score multiplier variable
score_multiplier: dw 2
mistakes: db 'Mistakes:0/3',0
t: db 'Timer:',0
undo: db 'Undo',0
notes: db 'Notes',0
wline1: dw' __   __ ___   _   _  __        __ ___  _   _   _',0 
wline2: dw' \ \ / // _ \ | | | | \ \      / /|_ _|| \ | | | |',0
wline3: dw'  \ V /| | | || | | |  \ \ /\ / /  | | |  \| | | |',0
wline4: dw'   | | | |_| || |_| |   \ V  V /   | | | |\  | |_|',0
wline5: dw'   |_|  \___/  \___/     \_/\_/   |___||_| \_| (_)',0
eline1 db '  _____          __  __ ______ ______      ________ _____  ', 0
eline2 db ' / ____|   /\   |  \/  |  ____/ __ \ \    / /  ____|  __ \ ', 0
eline3 db '| |  __   /  \  | \  / | |__ | |  | \ \  / /| |__  | |__) |', 0
eline4 db '| | |_ | / /\ \ | |\/| |  __|| |  | |\ \/ / |  __| |  _  / ', 0
eline5 db '| |__| |/ ____ \| |  | | |___| |__| | \  /  | |____| | \ \ ', 0
eline6 db ' \_____/_/    \_\_|  |_|______\____/   \/   |______|_|  \_\', 0
line1: db ' ____   _   _  ____    ___   _  __ _   _',0
line2: db'/ ___| | | | ||  _ \  / _ \ | |/ /| | | |',0
line3: db'\___ \ | | | || | | || | | ||   / | | | |',0
line4: db' ___) || |_| || |_| || |_| || . \ | |_| |',0
line5: db'|____/  \___/ |____/  \___/ |_|\_\ \___/',0
line6: db'                                        ',0
line7: db'   Press Enter to Start   ',0
r1: db 'HOW TO PLAY',0
r2: db '1. Use ARROW KEYS to move the cursor.',0
r3: db '2. Press ENTER  to take input.',0
r4: db '3. Press N for notes.',0
r5: db '4. Press U for undo.',0
r6: db 'Press ENTER to start',0
CHOOSELEVEL1: db'   _   _   _   _   _   _   _   _   _   _',0  
CHOOSELEVEL2: db'  / \ / \ / \ / \ / \ / \ / \ / \ / \ / \',0 
CHOOSELEVEL3: db' ( D ( I ( F ( F ( I ( C ( U ( L ( T ( Y )',0
CHOOSELEVEL4: db'  \_/ \_/ \_/ \_/ \_/ \_/ \_/ \_/ \_/ \_/',0
EASYLEVEL1: db'   _   _   _   _',0
EASYLEVEL2: db'  / \ / \ / \ / \',0
EASYLEVEL3: db' ( E ( A ( S ( Y )',0
EASYLEVEL4: db'  \_/ \_/ \_/ \_/',0 
MEDIUMLEVEL1:db'   _   _   _   _   _   _',0  
MEDIUMLEVEL2:db'  / \ / \ / \ / \ / \ / \',0
MEDIUMLEVEL3:db' ( M ( E ( D ( I ( U ( M )',0
MEDIUMLEVEL4:db'  \_/ \_/ \_/ \_/ \_/ \_/',0
HARDLEVEL1:db'   _   _   _   _',0
HARDLEVEL2:db'  / \ / \ / \ / \',0
HARDLEVEL3:db' ( H ( A ( R ( D )',0
HARDLEVEL4:db'  \_/ \_/ \_/ \_/',0 
easybool: db 0
mediumbool:db 0
hardbool:db 0
endbool:db 0
winbool:db 0
storedi: dw 0
minute: dw 0
seconds: dw 0
c: db 0
tick_counter: db 0
up: db 0
down: db 0
right: db 0
left: db 0
easy: db  'EASY',0
medium: db 'MEDIUM',0
hard: db 'HARD',0
mistakecount: db 0
scoreline db 'Score:0',0
timeline db 'Time: 0',0
storetimemin: dw 0
storetimesec: dw 0
notesbool: db 0
movesineasy: db 39
moveineasy: db 0
movesinmedium: db 39
moveinmedium:db 0
movesinhard: db 43
moveinhard: db 0
rowcompbool:db 0
undo_check_bool: db 0
temp_for_undo: dw 0
temp2_for_undo: dw 0
savediforundo: dw 0
score_valuefordi: dw 0
row_completion_check: db 0
col_completion_check: db 0
save_number_input_for_undo: dw 0
save_si_for_undo: dw 0
cardsE: db 6,6,4,5,5,3,3,4,3
cardsM: db 6,5,5,6,4,4,4,2,3
cardsH: db 5,5,5,7,7,3,5,4,2
unsolved1: db 1,0,8,0,4,0,0,7,5,0,0,3,1,2,7,4,8,9,0,0,0,0,0,3,6,2,0,0,5,1,0,0,6,0,0,0,8,3,0,9,0,0,5,0,0,0,0,0,0,0,8,2,1,0,0,0,4,7,0,0,9,5,2,0,0,0,2,0,4,1,3,0,6,1,2,0,0,5,0,4,0
solved1: db   0,2,0,6,0,9,3,0,0,5,6,0,0,0,0,0,0,0,7,4,9,8,5,0,0,0,1,2,0,0,4,3,0,7,9,8,0,0,7,0,1,2,0,6,4,4,9,6,5,7,0,0,0,3,3,8,0,0,6,1,0,0,0,9,7,5,0,8,0,0,0,6,0,0,0,3,9,0,8,0,7
unsolved2:db  0,0,0,0,5,0,4,9,1,3,1,0,0,0,0,6,0,0,0,4,0,0,0,1,8,2,3,9,3,0,7,1,0,2,0,0,6,8,1,5,4,2,7,3,0,0,7,2,0,0,0,5,1,6,0,0,4,0,0,5,0,0,2,7,0,6,0,0,0,0,4,0,0,0,3,0,0,4,9,0,0
solved2: db   2,6,8,3,0,7,0,0,0,0,0,9,4,2,8,0,5,7,5,0,7,9,6,0,0,0,0,0,0,5,0,0,6,0,8,4,0,0,0,0,0,0,0,0,9,4,0,0,8,9,3,0,0,0,8,9,0,1,7,0,3,6,0,0,5,0,2,3,9,1,0,8,1,2,0,6,8,0,0,7,5
unsolved3:db  0,3,5,1,0,0,9,0,4,4,8,0,0,5,9,0,0,2,2,0,1,4,6,7,0,0,3,0,0,0,0,7,0,0,5,0,0,0,9,8,1,0,0,3,7,8,7,4,5,0,3,0,2,1,0,0,8,0,3,5,2,4,0,0,4,0,0,0,6,7,0,5,0,5,6,2,4,1,0,0,0
solved3:db    6,0,0,0,2,8,0,7,0,0,0,7,3,0,9,1,6,0,0,9,0,0,0,0,5,8,0,1,2,3,6,0,4,8,0,9,5,6,0,0,0,2,4,0,0,0,0,0,0,9,0,6,0,0,9,1,0,7,0,0,0,0,6,3,0,2,9,8,0,0,1,0,7,0,0,0,0,0,3,9,8

clrscr:
    push ES
    push AX
    push DI
    mov ax, 0xb800         
    mov es, ax
    mov cx, 4000          
    mov di, 0              
    mov al, 0x20           
    mov ah, 0x00           
  clear_loop:
    mov [es:di], ax       
    add di, 2              
    loop clear_loop      
    pop DI
    pop AX
    pop ES
    ret

border:
    push ax
    push es
    push di
    push cx
    mov ax, 0xb800  
    mov es, ax       
    xor di, di       
    mov cx, 40       
    mov ah, 0x03     


    borderloop_top:
    mov al, 0x5D      
    mov [es:di], ax   
    add di, 2
    mov al, 0x5B      
    mov [es:di], ax
    add di, 2
    loop borderloop_top

   
    mov di, 0
    mov cx, 50       
    borderloop_left:
    mov al, 0x5D      
    mov [es:di], ax   
    add di,160
    loop borderloop_left


    mov cx, 40       
    mov di, 7840     
    borderloop_bottom:
    mov al, 0x5D      
    mov [es:di], ax  
    add di, 2
    mov al, 0x5B     
    mov [es:di], ax   
    add di, 2
    loop borderloop_bottom

    
    mov di, 158
    mov cx, 50       
    borderloop_right:
    mov al, 0x5B    
    mov [es:di], ax   
    add di, 160       
    loop borderloop_right

    pop cx
    pop di
    pop es
    pop ax
    ret

print_sudoko:
    push ES
    push ax
    push di
    push si
    push cx
    mov ax,0xb800
    mov es,ax
    xor ax,ax
    mov ah,0x04
    xor cx,cx
    xor di,di
    mov di,74
    mov si,sudoko
    mov cx,6
  l1:
    mov al,[si]
    mov [es:di],ax
    add di,2
    inc si 
    loop l1
    pop cx
    pop si
    pop di
    pop ax
    pop ES
    ret

print_score_label:
    push ES
    push ax
    push di
    push si
    push cx
    mov ax,0xb800
    mov es,ax
    xor ax,ax
    mov ah,0x03
    xor cx,cx
    xor di,di
    mov di,322
    mov si,score
    mov cx,7
  l2:
    mov al,[si]
    mov [es:di],ax
    add di,2
    add si,1 
    loop l2
    pop cx
    pop si
    pop di
    pop ax
    pop ES
    ret

print_mistakes:
    push ES
    push ax
    push di
    push si
    push cx
    mov ax,0xb800
    mov es,ax
    xor ax,ax
    mov ah,0x03
    xor cx,cx
    xor di,di
    mov di,392
    mov si,mistakes
    mov cx,12
  l3:
    mov al,[si]
    mov [es:di],ax
    add di,2
    inc si
    loop l3
    pop cx
    pop si
    pop di
    pop ax
    pop ES
    ret

print_t:

    push ES
    push ax
    push di
    push si
    push cx
    mov ax,0xb800
    mov es,ax
    xor ax,ax
    mov ah,0x03
    xor cx,cx
    xor di,di
    mov di,454
    mov si,t
    mov cx,6
  l4:
    mov al,[si]
    mov [es:di],ax
    add di,2
    inc si 
    loop l4
    pop cx
    pop si
    pop di
    pop ax
    pop ES

    ret

Grid:
    push es
    push ax
    push si
    push di
    push cx
    push bx
    push dx
    mov ax,0xb800
    mov es,ax
    mov si,666
    ; CYAN PART
    mov di,si
    mov ah,0x03
    ;horizontal
    add di,640

    mov bx,9
 da:
    mov cx,54
 dc:
    mov al,0xC4
    mov[es:di],ax
    add di,2
    loop dc 
    add di,532
    dec bx
    inc dx
    cmp bx,0
    jnz da

    ;vertical lines
    mov di,si
    add di,160
    xor dx,dx
    mov bx,9
 dg:
    mov cx,36
 de:
    cmp dx,3
    jnz dm
    mov al,0xC5
    mov [es:di],ax
    add di,160
    xor dx,dx
    jmp dn
    dm:
    mov al,0xB3
    mov [es:di],ax
    add di,160
    inc dx
    dn:
    loop de
    sub di,5748
    dec bx
    cmp bx,0
    jnz dg

    ; YELLOW PART
    mov di,si
    mov ah,0x0E
    ;printing upper right bracket
    mov di,si
    add di,108
    mov al,0xBF
    mov [es:di],ax
    ;upper left bracket
    mov di,si
    mov al,0xDA
    mov [es:di],ax
    add di,2

    ;horizontal
    mov bx,4
 ab:
    mov cx,53
 aa:
    mov al,0xc4
    mov [es:di],ax
    add di,2
    loop aa
    add di,1814
    dec bx
    cmp bx,0
    jnz ab
    ;printing vertical lines
    mov di,si
    add di,160
    mov bx,0
 bb:
    mov cx,36
    xor dx,dx
 ba:
    cmp dh,11
    jz bc
    mov al,0xB3
    mov [es:di],ax
    add di,160
    inc dh
    jmp bd
    bc:
        cmp bx,0
        jz bf
        cmp bx,3
        jz bg
        mov al,0xC5
        mov [es:di],ax
        add di,160
        xor dh,dh
        jmp bd
    bf:
        mov al,0xC3
        mov [es:di],ax
        add di,160
        mov dh,0
        jmp bd
    bg:
        mov al,0xb4
        mov [es:di],ax
        add di,160
        xor dh,dh
        jmp bd 
    bd:
    loop ba
    sub di,5724
    inc bx
    cmp bx,4
    jnz bb

    ; printing Ts
    mov di,si
    add di,36
    mov cx,2
 ca:
    mov al,0xC2
    mov [es:di],ax
    add di,36
    loop ca
    
    mov di,si
    add di,5796
    mov cx,2
 cb:
    mov al,0xC1
    mov [es:di],ax
    add di,36
    loop cb


    ;printing lower left bracket
    mov di,si
    add di,5760
    mov al,0xc0
    mov [es:di],ax
    ;printing lower right bracket
    mov di,si
    add di,5868
    mov al,0xD9
    mov [es:di],ax

    pop dx
    pop bx
    pop cx
    pop di
    pop si
    pop ax
    pop es
    ret

print_level_label:
   push es
   push ax
   push cx
   push di 
   mov ax,0xb800
   mov es,ax
   xor ax,ax
   cmp byte [easybool],1
   jne nextlevelcheck55
   mov di,236
   mov si, easy
   p:
   mov al,[si]
   cmp al,0
   je q 
   mov ah,0x0E
   mov [es:di],ax
   inc si
   add di,2
   jmp p
   q:
   nextlevelcheck55:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck56
   mov si, medium
   mov di,234
   r:
   mov al,[si]
   cmp al,0
   je u
   mov ah,0x0E
   mov [es:di],ax
   inc si
   add di,2
   jmp r
   u:
   nextlevelcheck56:
   
   cmp byte [hardbool],1
   jne nextlevelcheck57
   mov si, hard
   mov di,236
   w:
   mov al,[si]
   cmp al,0
   je x
   mov ah,0x0E
   mov [es:di],ax
   inc si
   add di,2
   jmp w
   x:
   nextlevelcheck57:
   pop di
   pop cx
   pop ax
   pop es
   ret

cards:
    push es
    push ax
    push si
    push di
    push cx
    push bx
    mov ax,0xb800
    mov es,ax
    mov si,6586
    mov di,si
    mov ah,0x0E
    mov al,0xDA
    mov [es:di],ax
    add di,12
    mov cx,8
 cardsa:
    mov al,0xC2
    mov [es:di],ax
    add di,12
    loop cardsa
    mov al,0xBF
    mov [es:di],ax

    mov di,si
    add di,160
    mov cx,10
 cardsb:
    mov al,0xB3
    mov[es:di],ax
    add di,12
    loop cardsb
    mov di,si
    add di,320
    mov al,0xC3
    mov [es:di],ax
    add di,12
    mov cx,8
 cardsc:
    mov al,0xC5
    mov [es:di],ax
    add di,12
    loop cardsc
    
    mov al,0xB4
    mov [es:di],ax

    mov di,si
    add di,2
    mov bx,9
 cardse:
    mov cx,5
 cardsd:
    mov al,0xC4
    mov [es:di],ax
    add di,2
    loop cardsd
    add di,2
    dec bx
    cmp bx,0
    jnz cardse

    mov di,si
    add di,322
    mov bx,9
 cardsg:
    mov cx,5
 cardsf:
    mov al,0xC4
    mov [es:di],ax
    add di,2
    loop cardsf
    add di,2
    dec bx
    cmp bx,0
    jnz cardsg

    mov di,si
    add di,480
    mov cx,10
 cardsi:
    mov al,0xB3
    mov[es:di],ax
    add di,12
    loop cardsi

    mov di,si
    add di,640
    mov cx,10
 cardsj:
    cmp cx,10
    je hi 
    cmp cx,1
    je hi2
    mov al,0xC1
    jmp s
    hi:
      mov al,0xC0
      jmp s 
    hi2:
      mov al,0xD9
    s:
    mov [es:di],ax
    add di,12
    loop cardsj

    mov di,si
    add di,642
    mov bx,9
 cardsm:
    mov cx,5
 cardsn:
    mov al,0xC4
    mov [es:di],ax
    add di,2
    loop cardsn
    add di,2
    dec bx
    cmp bx,0
    jnz cardsm
    ; printing number of cards
    call cardnumbers
    ; printing cards
    mov ah,0x04
    mov di,si
    add di,486
    mov al,0x31
    mov cx,9
 cardsk:
    mov [es:di],ax
    inc al
    add di,12
    loop cardsk
    pop bx
    pop cx
    pop di
    pop si
    pop ax
    pop es
    ret

undo_button:
    push es
    push ax
    push di
    push si
    push cx
    push bx
    mov ax,0xb800
    mov es,ax
    mov si,7386
    mov di,si
    mov ah,0x0E
    mov al,0xDA
    mov [es:di],ax
    add di,2
    mov al,0xC4
    mov bx,2
 undoc:
    mov cx,6
 undoa:
    mov [es:di],ax
    add di,2
    loop undoa
    add di,308
    dec bx
    cmp bx,0
    jnz undoc
    mov di,si 
    add di,14
    mov al,0xBF
    mov [es:di],ax
    mov di,si
    add di,160
    mov al,0xB3
    mov cx,2
 undob:
    mov [es:di],ax
    add di,14
    loop undob

    mov di,si
    add di,320
    mov al,0xC0
    mov[es:di],ax
    add di,14
    mov al,0xD9
    mov [es:di],ax

    ;printing undo
    mov di,si
    add di,164
    mov si,undo
    mov cx,4
    mov ah,0x04
 undod:
    mov al,[si]
    mov [es:di],ax
    add di,2
    add si,1 
    loop undod
    pop bx
    pop cx
    pop si
    pop di
    pop ax
    pop es
    ret

notes_button:
    push es
    push ax
    push di
    push si
    push cx
    push bx
    mov ax,0xb800
    mov es,ax
    mov si,7478
    mov di,si
    mov ah,0x0E
    mov al,0xDA
    mov [es:di],ax
    add di,2
    mov al,0xC4
    mov bx,2
 notesc:
    mov cx,7
 notesa:
    mov [es:di],ax
    add di,2
    loop notesa
    add di,306
    dec bx
    cmp bx,0
    jnz notesc
    mov di,si 
    add di,16
    mov al,0xBF
    mov [es:di],ax
    mov di,si
    add di,160
    mov al,0xB3
    mov cx,2
 notesb:
    mov [es:di],ax
    add di,16
    loop notesb

    mov di,si
    add di,320
    mov al,0xC0
    mov[es:di],ax
    add di,16
    mov al,0xD9
    mov [es:di],ax

    ;printing notes
    mov di,si
    add di,164
    mov si,notes
    mov cx,5
    mov ah,0x04
 notesd:
    mov al,[si]
    mov [es:di],ax
    add di,2
    add si,1 
    loop notesd
    pop bx
    pop cx
    pop si
    pop di
    pop ax
    pop es
    ret

numbers:
   push es
   push ax
   push cx
   push bx
   push di
   push si

   mov ax,0xb800
   mov es,ax
   mov di,992
   cmp byte [easybool],1
   jne nextlevelcheck10
   mov si,solved1
   nextlevelcheck10:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck11
   mov si,solved2
   nextlevelcheck11:

   cmp byte [hardbool],1
   jne nextlevelcheck12
   mov si,solved3
   nextlevelcheck12:
   mov bx,9
   ultimate_number_loop:
   mov cx,9
   loopfornumbers1:
   mov al,[si]
   add al,0x30
   mov ah,0x04
   cmp al,'0'
   jne printnum
   mov al,0x20
   printnum:
   mov [es:di],ax
   add di,12
   inc si
   loop loopfornumbers1
   add di,532
   dec bx
   jnz ultimate_number_loop
   pop si
   pop di
   pop bx
   pop cx
   pop ax
   pop ES
   ret

scrollup:
    push bp
    mov bp, sp
    push ax
    push cx
    push si
    push di
    push es
    push ds
    cld
    xor si, si
    mov ax, 0xb800
    mov es, ax
    mov ds, ax
    mov di, 12000
    mov cx, 2000
    rep movsw
    mov cx,2000
    mov di,0
    mov si, 4000
    rep movsw
    pop ds
    pop es
    pop di
    pop si
    pop cx
    pop ax
    pop bp
    ret 

scrolldown:
    push bp
    mov bp, sp
    push ax
    push cx
    push si
    push di
    push es
    push ds
    mov si, 3998
    mov cx, 2000
    mov ax, 0xb800
    mov es, ax
    mov ds, ax
    mov di, 7998
    std
    rep movsw
    mov cx,2000
    mov di,3998
    mov si,15998
    rep movsw
    pop ds
    pop es
    pop di
    pop si
    pop cx
    pop ax
    pop bp
    ret 

clrscr_start:
    push ES
    push AX
    push DI
    push cx
    mov ax, 0xb800         
    mov es, ax
    mov cx, 4000          
    mov di, 0              
    mov al, 0x20           
    mov ah, 0x00           
  clear_lo:
    mov [es:di], ax       
    add di, 2              
    loop clear_lo
    xor di,di   
    add di,2 
    mov cx,500
    mov ah,0x03
    mov al,206
  li:
    mov [es:di],ax
    add di,8
    loop li    
    pop cx
    pop DI
    pop AX
    pop ES
    ret

startscreen:
  push es
  push ax
  push di
  push cx
  push si
  mov ax,0xb800
  mov es,ax
  mov ah,0x02
  mov cx,2
  loopforstartscreen:
  mov di,1000
  mov si,line1
 startscreena:
  mov al,[si]
  cmp al,0
  jz startscreenb
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp startscreena
  startscreenb:
  
  mov di,1160
  mov si,line2
 startscreenc:
  mov al,[si]
  cmp al,0
  jz startscreend
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp startscreenc
  startscreend:

  mov di,1320
  mov si,line3
 startscreene:
  mov al,[si]
  cmp al,0
  jz startscreenf
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp startscreene
  startscreenf:

  mov di,1480
  mov si,line4
 startscreeng:
  mov al,[si]
  cmp al,0
  jz startscreenh
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp startscreeng
  startscreenh:

  mov di,1640
  mov si,line5
 startscreeni:
  mov al,[si]
  cmp al,0
  jz startscreenj
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp startscreeni
  startscreenj:
  
  mov di,1800
  mov si,line6
 startscreenk:
  mov al,[si]
  cmp al,0
  jz startscreenl
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp startscreenk
  startscreenl:
  mov ah,0x0e
  call delay
  dec cx
  jnz loopforstartscreen
  mov di,2136
  mov si,line7 
  mov ah,0xBE
  startscreenm:
  mov al,[si]
  cmp al,0
  jz startscreenn
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp startscreenm
  startscreenn:
  pop si
  pop cx
  pop di
  pop ax
  pop es
  ret

howtoplay:
  push es
  push ax
  push di
  push cx
  push si
  mov ax,0xb800
  mov es,ax
  mov ah,0x34
  mov di,708
  mov si,r1
 howtoplaya:
  mov al,[si]
  cmp al,0
  jz howtoplayb
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp howtoplaya
  howtoplayb:
  
  mov ah,0x4E
  mov di,1160
  mov si,r2
 howtoplayc:
  mov al,[si]
  cmp al,0
  jz howtoplayd
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp howtoplayc
  howtoplayd:

  mov di,1320
  mov si,r3
 howtoplaye:
  mov al,[si]
  cmp al,0
  jz howtoplayf
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp howtoplaye
  howtoplayf:

  mov di,1480
  mov si,r4
 howtoplayg:
  mov al,[si]
  cmp al,0
  jz howtoplayh
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp howtoplayg
  howtoplayh:

  mov di,1640
  mov si,r5
 howtoplayi:
  mov al,[si]
  cmp al,0
  jz howtoplayj
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp howtoplayi
  howtoplayj:

 mov di,2300
 mov ah,0xBE
  mov si,r6
 howtoplayk:
  mov al,[si]
  cmp al,0
  jz howtoplayl
  mov [es:di],ax
  add di,2
  inc si
  call delay
  jmp howtoplayk
  howtoplayl:
  
  pop si
  pop cx
  pop di
  pop ax
  pop es
  ret

delay:
    push cx
    mov cx, 0x6FFF
    delay_loopa:
    dec cx
    jnz delay_loopa
    pop cx 
    ret

cardnumbers:
   push es
   push ax
   push cx
   push bx
   push di
   mov ax,0xb800
   mov es,ax
   xor ax,ax
   ;printing card numbers
    mov ah,0x03
    mov di,6752
    cmp byte [is_Up],1
    jne ne
    sub di,4000
    ne:
    xor bx,bx
    mov cx,9
 cardsh:
   cmp byte [easybool],1
   jne nextlevelcheck13
   mov al,[cardsE+bx]
   nextlevelcheck13:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck14
   mov al,[cardsM+bx]
   nextlevelcheck14:
   
   cmp byte [hardbool],1
   jne nextlevelcheck15
   mov al,[cardsH+bx]
   nextlevelcheck15:
   
    add al,0x30
    mov [es:di],ax
    inc bx
    add di,12
   loop cardsh
   pop di
   pop bx
   pop cx
   pop ax
   pop es
   ret

changecardnumber:
   push bp
   mov bp,sp
   push ax
   push cx
   push bx
   push dx
   push si

   cmp byte [easybool],1
   jne nextlevelcheck16
   mov si,cardsE
   nextlevelcheck16:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck17
   mov si,cardsM
   nextlevelcheck17:
   
   cmp byte [hardbool],1
   jne nextlevelcheck18
   mov si,cardsH
   nextlevelcheck18:

  mov cx,9
  xor bx,bx
  mov dl,1

 loopnumber:
   mov dh,[bp+4]
   sub dh,0x30
   cmp byte dl, dh
   jne goON
   mov al,[si+bx]     
   dec al            
   mov [si+bx],al 
   jmp en
 goON:
   inc bx             ; Increment bx by 1 to access the next byte
   inc dx             ; Increment dx to match the element number
   loop loopnumber

 en:
   pop si
   pop dx
   pop bx
   pop cx
   pop ax
   pop bp
   ret 2

changecardnumber_for_undo:
   push bp
   mov bp,sp
   push ax
   push cx
   push bx
   push dx
   push si

   cmp byte [easybool],1
   jne nextlevelcheck44
   mov si,cardsE
   nextlevelcheck44:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck45
   mov si,cardsM
   nextlevelcheck45:
   
   cmp byte [hardbool],1
   jne nextlevelcheck46
   mov si,cardsH
   nextlevelcheck46:

  mov cx,9
  xor bx,bx
  mov dl,1

 loopnumber2:
   mov dh,[bp+4]
   cmp byte dl, dh
   jne goONN
   mov al,[si+bx]     
   inc al            
   mov [si+bx],al 
   jmp enn
 goONN:
   inc bx             ; Increment bx by 1 to access the next byte
   inc dx             ; Increment dx to match the element number
   loop loopnumber2

 enn:
   pop si
   pop dx
   pop bx
   pop cx
   pop ax
   pop bp
   ret 2

endscreen:
    push es
    push ax
    push di
    push cx
    push si
    mov ax, 0xb800
    mov es, ax
    
    mov ah, 0x0E          

    mov di, 982            
    mov si, eline1
 endscreena:
    mov al, [si]
    cmp al, 0
    jz endscreenb
    mov [es:di], ax       
    add di, 2
    inc si
    call delay
    jmp endscreena
 endscreenb:

    mov di, 1142           
    mov si, eline2
 endscreenc:
    mov al, [si]
    cmp al, 0
    jz endscreend
    mov [es:di], ax      
    add di, 2
    inc si
    call delay
    jmp endscreenc
 endscreend:

    mov di, 1302           
    mov si, eline3
 endscreene:
    mov al, [si]
    cmp al, 0
    jz endscreenf
    mov [es:di], ax       
    add di, 2
    inc si
    call delay
    jmp endscreene
 endscreenf:

    mov di, 1462           
    mov si, eline4
 endscreeng:
    mov al, [si]
    cmp al, 0
    jz endscreenh
    mov [es:di], ax       
    add di, 2
    inc si
    call delay
    jmp endscreeng
 endscreenh:

    mov di, 1622          
    mov si, eline5
 endscreeni:
    mov al, [si]
    cmp al, 0
    jz endscreenj
    mov [es:di], ax       
    add di, 2
    inc si
    call delay
    jmp endscreeni
 endscreenj:

    mov di, 1782          
    mov si, eline6
 endscreenk:
    mov al, [si]
    cmp al, 0
    jz endscreenl
    mov [es:di], ax      
    add di, 2
    inc si
    call delay
    jmp endscreenk
 endscreenl:

    mov ah, 0x0E           
    mov di, 2102           
    mov si, scoreline
 endscreeno:
    mov al, [si]
    cmp al, 0
    jz endscreenp
    mov [es:di], ax     
    add di, 2
    inc si
    call delay
    jmp endscreeno
 endscreenp:
 call print_score

    mov ah, 0x0E           
    mov di, 2200          
    mov si, timeline
 endscreenq:
    mov al, [si]
    cmp al, 0
    jz endscreenr
    mov [es:di], ax     
    add di, 2
    inc si
    call delay
    jmp endscreenq
 endscreenr:

 mov ax,[storetimemin]
 push ax
 call display_minutes
 mov ax,[storetimesec]
 push ax
 call display_seconds
    pop si
    pop cx
    pop di
    pop ax
    pop es
    ret

winscreen:
    push es
    push ax
    push di
    push cx
    push si
    mov ax, 0xb800
    mov es, ax

    mov ah, 0x0E          

    mov di, 988          
    mov si, wline1
 winscreena:
    mov al, [si]
    cmp al, 0
    jz winscreenb
    mov [es:di], ax       
    add di, 2
    inc si
    call delay
    jmp winscreena
 winscreenb:

    mov di, 1148           
    mov si, wline2
 winscreenc:
    mov al, [si]
    cmp al, 0
    jz winscreend
    mov [es:di], ax      
    add di, 2
    inc si
        call delay
    jmp winscreenc
 winscreend:

    mov di, 1308           
    mov si, wline3
 winscreene:
    mov al, [si]
    cmp al, 0
    jz winscreenf
    mov [es:di], ax       
    add di, 2
    inc si
        call delay
    jmp winscreene
 winscreenf:

    mov di, 1468           
    mov si, wline4
 winscreeng:
    mov al, [si]
    cmp al, 0
    jz winscreenh
    mov [es:di], ax       
    add di, 2
    inc si
        call delay
    jmp winscreeng
 winscreenh:

    mov di, 1628         
    mov si, wline5
 winscreeni:
    mov al, [si]
    cmp al, 0
    jz winscreenj
    mov [es:di], ax       
    add di, 2
    inc si
        call delay
    jmp winscreeni
    

 winscreenj:
    mov ah, 0x0E           
    mov di, 2102          
    mov si, scoreline
 winscreeno:
    mov al, [si]
    cmp al, 0
    jz winscreenp
    mov [es:di], ax     
    add di, 2
    inc si
        call delay
    jmp winscreeno
   winscreenp:

    mov ah, 0x0E           
    mov di, 2200          
    mov si, timeline
 winscreenq:
    mov al, [si]
    cmp al, 0
    jz winscreenr
    mov [es:di], ax     
    add di, 2
    inc si
        call delay
    jmp winscreenq
 winscreenr:
 mov ax,[storetimemin]
 push ax
 call display_minutes
 mov ax,[storetimesec]
 push ax
 call display_seconds
 call print_score
 mov ah, 0x0E           
    pop si
    pop cx
    pop di
    pop ax
    pop es
    ret

endwinborder:
    push ax
    push es
    push di
    push cx
    mov ax,0xb800
    mov es,ax
    mov ah, 0x03
    xor di, di
    mov cx, 40             
 endborderloop_top:
    mov al, 0x5D           
    mov [es:di], ax
    add di, 2
    mov al, 0x5B          
    mov [es:di], ax
    add di, 2
    loop endborderloop_top


    mov cx, 23             
    mov di, 160           
 borderloop_sides:
    mov al, 0x5D           
    mov [es:di], ax      
    add di, 158            
    mov al, 0x5B           
    mov [es:di], ax        
    sub di, 158           
    add di, 160            
    loop borderloop_sides

    mov cx, 40
    mov di, 3840           
 endborderloop_bottom:
    mov al, 0x5D           
    mov [es:di], ax
    add di, 2
    mov al, 0x5B           
    mov [es:di], ax
    add di, 2
    loop endborderloop_bottom
    pop cx
    pop di
    pop es
    pop ax
    ret

print_choose_level:
    push ax
    push es
    push si
    push di
    mov ax,0xb800
    mov es,ax
    mov di, 676           
   mov si, CHOOSELEVEL1
 choose_level_a:
    mov al, [si]
    cmp al, 0
    jz  choose_level_b
    mov ah,0x0E
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_a
  choose_level_b:

    mov di, 836        
   mov si, CHOOSELEVEL2
 choose_level_c:
    mov al, [si]
    cmp al, 0
    jz  choose_level_d
    mov ah,0x0E
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_c
  choose_level_d:

    mov di, 996           
    mov si, CHOOSELEVEL3
 choose_level_e:
    mov al, [si]
    cmp al, 0
    jz  choose_level_f
    mov ah,0x0E
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_e
  choose_level_f:

    mov di, 1156           
    mov si, CHOOSELEVEL4
 choose_level_g:
    mov al, [si]
    cmp al, 0
    jz  choose_level_h
    mov ah,0x0E
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_g
  choose_level_h:

    mov di, 1820       
    mov si, EASYLEVEL1
 choose_level_i:
    mov al, [si]
    cmp al, 0
    jz  choose_level_j
    mov ah,0x0A
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_i
  choose_level_j:

    mov di, 1980       
    mov si, EASYLEVEL2
 choose_level_k:
    mov al, [si]
    cmp al, 0
    jz  choose_level_l
    mov ah,0x0A
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_k
  choose_level_l:

    mov di, 2140       
    mov si, EASYLEVEL3
 choose_level_m:
    mov al, [si]
    cmp al, 0
    jz  choose_level_n
    mov ah,0x0A
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_m
  choose_level_n:

    mov di, 2300       
    mov si, EASYLEVEL4
 choose_level_o:
    mov al, [si]
    cmp al, 0
    jz  choose_level_p
    mov ah,0x0A
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_o
  choose_level_p:

    mov di, 2452     
    mov si, MEDIUMLEVEL1
 choose_level_q:
    mov al, [si]
    cmp al, 0
    jz  choose_level_r
    mov ah,0x0D
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_q
  choose_level_r:

    mov di, 2612       
    mov si, MEDIUMLEVEL2
 choose_level_s:
    mov al, [si]
    cmp al, 0
    jz  choose_level_t
    mov ah,0x0D
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_s
  choose_level_t:

    mov di, 2772      
   mov si, MEDIUMLEVEL3
  choose_level_u:
    mov al, [si]
    cmp al, 0
    jz  choose_level_v
    mov ah,0x0D
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_u
  choose_level_v:

    mov di, 2932       
    mov si, MEDIUMLEVEL4
 choose_level_w:
    mov al, [si]
    cmp al, 0
    jz  choose_level_x
    mov ah,0x0D
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_w
  choose_level_x:

    mov di, 3100      
    mov si, HARDLEVEL1
 choose_level_y:
    mov al, [si]
    cmp al, 0
    jz  choose_level_z
    mov ah,0x04
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_y
  choose_level_z:

    mov di, 3260       
    mov si, HARDLEVEL2
 choose_level_aa:
    mov al, [si]
    cmp al, 0
    jz  choose_level_bb
    mov ah,0x04
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_aa
  choose_level_bb:

    mov di, 3420       
    mov si, HARDLEVEL3
 choose_level_cc:
    mov al, [si]
    cmp al, 0
    jz  choose_level_dd
    mov ah,0x04
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_cc
  choose_level_dd:

    mov di, 3580       
    mov si, HARDLEVEL4
 choose_level_ee:
    mov al, [si]
    cmp al, 0
    jz  choose_level_ff
    mov ah,0x04
    mov [es:di], ax       
    add di, 2
    inc si
    jmp  choose_level_ee
  choose_level_ff:

    pop di
    pop si
    pop es
    pop ax
    ret

chooselevel:
    push ax
    loopforchoose:
    xor ax,ax
    int 16h
    cmp ah,0x12 ;e
    jne nextlevel
    mov byte [easybool],1
    jmp endlevelsearch
    nextlevel:
    cmp ah,0x32 ;m
    jne nextlevel2
    mov byte [mediumbool],1
    jmp endlevelsearch
    nextlevel2:
    cmp ah,0x23 ;h
    jne nextlevel3
    mov byte [hardbool],1
    jmp endlevelsearch
    nextlevel3:
    jmp loopforchoose
    endlevelsearch:
    pop ax
    ret

HOWTOPLAY:
   push ax
    call howtoplay  
    mov ax,0  
   nahh:    
    int 16h    
    cmp ah,0x1C    
    jne nahh  
   pop ax  
    ret

checkwin:
   push ax
   push bx
   push cx
   push dx
   push si
   push es
   mov ax,0xb800
   mov es,ax
   cmp byte [easybool],1
   jne nextlevelcheck19
   mov al,[moveineasy]
   mov bl,[movesineasy]
   cmp al,bl
   jne nextlevelcheck21
   mov byte [winbool],1
   call clrscr
   call endwinborder
   call winscreen
   mov ax,0X4c00
   int 21h
   nextlevelcheck19:
   cmp byte [mediumbool],1
   jne nextlevelcheck20
   mov al,[moveinmedium]
   mov bl,[movesinmedium]
   cmp al,bl
   jne nextlevelcheck21
   mov byte [winbool],1
   call clrscr
   call endwinborder
   call winscreen
   
   mov ax,0X4c00
   int 21h
   nextlevelcheck20:
   
   cmp byte [hardbool],1
   jne nextlevelcheck21
   mov al,[moveinhard]
   mov bl,[movesinhard]
   cmp al,bl
   jne nextlevelcheck21
   mov byte [winbool],1
   call clrscr
   call endwinborder
   call winscreen
   notend2:
   mov ah,0
   int 16h
   cmp ah,0x2d
   je start
   jmp notend2
   nextlevelcheck21:
   pop es
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
  ret

printmitakecount:
   push es 
   push ax
   push di
   mov ax,0xb800
   mov es,ax
   cmp byte [is_Up],0
   jne ena
   mov di,410
   mov al,[mistakecount]
   add al,0x30
   mov ah,0x04
   mov [es:di],ax
   ena:
   cmp byte [mistakecount],3
   jne skiptogame
   mov byte [endbool],1
   call clrscr
   call endwinborder
   call endscreen
   notend:
   mov ah,0
   int 16h
   cmp ah,0x2d
   je start
   jmp notend
   skiptogame:
   pop di
   pop ax
   pop ax
   ret
 
update_score:
    push ax
    push bx
    push cx
    mov ax, [score_value]
    mov bx, [score_increment]
    mov cx, [score_multiplier]
    mul cx
    add ax, bx
    mov [score_value], ax
    pop cx
    pop bx
    pop ax
    ret

print_score:
    push ax
    push bx
    push cx
    push dx
    push di
    push es
    mov ax, [score_value]
    mov bx, 10
    mov cx, 0
 print_score_loop:
    xor dx, dx
    div bx
    add dl, '0'
    add dh, 7
    push dx
    inc cx
    cmp ax, 0
    jne print_score_loop
    mov ax, 0xb800
    mov es, ax
    cmp byte [winbool],1
    je skipthiss
    cmp byte [endbool],1
    jne skipthis
    skipthiss:
    mov di,2114
    jmp print_score_print_loop
    skipthis:
    mov di, 334
 print_score_print_loop:
    pop ax
    mov ah,0x04
    mov [es:di], ax
    add di, 2
    loop print_score_print_loop
    pop es
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

generate_sound:
    push cx
    mov al, 0xB6
    out 0x43, al
    out 0x42, al
    mov al, ah
    out 0x42, al
    in al, 0x61
    or al, 0x03
    out 0x61, al
    mov cx, 10000
 delay_loop:
    loop delay_loop
    in al, 0x61
    and al, 0xFC
    out 0x61, al
    pop cx
    ret

notescheck1:
   push bp
   mov bp,sp
   push ax
   push bx
   push cx
   push dx
   push si
   mov al, [down]
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0
   cmp byte [easybool],1
   jne nextchoice
   mov si, solved1
   nextchoice:
   
   cmp byte [mediumbool],1
   jne nextchoice2
   mov si, solved2
   nextchoice2:

   cmp byte [hardbool],1
   jne nextchoice3
   mov si, solved3
   nextchoice3:

   add si, ax
   mov cx,0
   mov cl,[right]
   cmp cl,0
   je endit
   loopfornotescheck1:
   sub si,1
   mov bl,[si]
   cmp bl,0
   je skipcheck
   xor bx,bx
   mov bl,[si]
   add bl,0x30
   mov dx,[bp+4]
   cmp dl,bl
   jne skipcheck
   mov byte [notesbool],1
   jmp endit
   skipcheck:
   loop loopfornotescheck1
   endit:
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
   ret 

notescheck2:
   push bp
   mov bp,sp
   push ax
   push bx
   push cx
   push dx
   push si
   mov al, [down]
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0

   cmp byte [easybool],1
   jne nextchoice4
   mov si, solved1
   nextchoice4:
   
   cmp byte [mediumbool],1
   jne nextchoice5
   mov si, solved2
   nextchoice5:

   cmp byte [hardbool],1
   jne nextchoice6
   mov si, solved3
   nextchoice6:
   
   add si, ax
   mov cx,0
   mov cl,8
   sub cl,[right]
   cmp cl,0
   je enditt
   loopfornotescheck2:
   add si,1
   mov bl,[si]
   cmp bl,0
   je skipcheck2
   xor bx,bx
   mov bl,[si]
   add bl,0x30
   mov dx,[bp+4]
   cmp dl,bl
   jne skipcheck2
   mov byte [notesbool],1
   jmp enditt
   skipcheck2:
   loop loopfornotescheck2
   enditt:
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
   ret

notescheck3:
   push bp
   mov bp,sp
   push ax
   push bx
   push cx
   push dx
   push si
   mov al, [down]
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0

   cmp byte [easybool],1
   jne nextchoice7
   mov si, solved1
   nextchoice7:
   
   cmp byte [mediumbool],1
   jne nextchoice8
   mov si, solved2
   nextchoice8:

   cmp byte [hardbool],1
   jne nextchoice9
   mov si, solved3
   nextchoice9:

   add si, ax
   mov cx,0
   mov cl,[down]
   cmp cl,0
   je enditt
   loopfornotescheck3:
   sub si,9
   mov bl,[si]
   cmp bl,0
   je skipcheck3
   xor bx,bx
   mov bl,[si]
   add bl,0x30
   mov dx,[bp+4]
   cmp dl,bl
   jne skipcheck3
   mov byte [notesbool],1
   jmp endittt
   skipcheck3:
   loop loopfornotescheck3
   endittt:
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
   ret 

notescheck4:
   push bp
   mov bp,sp
   push ax
   push bx
   push cx
   push dx
   push si
   mov al, [down]
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0

   cmp byte [easybool],1
   jne nextchoice10
   mov si, solved1
   nextchoice10:
   
   cmp byte [mediumbool],1
   jne nextchoice11
   mov si, solved2
   nextchoice11:

   cmp byte [hardbool],1
   jne nextchoice12
   mov si, solved3
   nextchoice12:

   add si, ax
   mov cx,0
   mov cl,8
   sub cl,[down]   
   cmp cl,0
   je enditt
   loopfornotescheck4:
   add si,9
   mov bl,[si]
   cmp bl,0
   je skipcheck4
   xor bx,bx
   mov bl,[si]
   add bl,0x30
   mov dx,[bp+4]
   cmp dl,bl
   jne skipcheck4
   mov byte [notesbool],1
   jmp enditttt
   skipcheck4:
   loop loopfornotescheck4
   enditttt:
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
   ret 

Notes:
   push es
   push ax
   push bx
   push cx
   push dx
   xor bx,bx
   mov al, [down]
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0
   cmp byte [easybool],1
   jne nextlevelcheck1
   mov si, unsolved1
   nextlevelcheck1:

   cmp byte [mediumbool],1
   jne nextlevelcheck2
   mov si,unsolved2
   nextlevelcheck2:

   cmp byte [hardbool],1
   jne nextlevelcheck3
   mov si,unsolved3
   nextlevelcheck3:

   add si, ax
   mov bl, [si]
   add bl,0x30

   sub di,162
   mov ax,0xb800
   mov es,ax
   xor ax,ax
   mov cx,5
   mov al,0x31
   loopfornotes1:
   
   push ax
   call notescheck1
   pop ax
   push ax
   call notescheck2
   pop ax
   push ax
   call notescheck3
   pop ax
   push ax
   call notescheck4
   pop ax
   cmp byte [notesbool],1
   jne printnotenumber
   mov dl,0x20
   mov dh,0x07
   mov [es:di],dx
   add di,2
   mov byte [notesbool],0
   jmp nextnote
   printnotenumber:
   mov ah,0x03
   mov [es:di],ax
   add di,2
   jmp nextnote
   skipnote:
   add cx,1
   nextnote:
   inc al
   loop loopfornotes1

   add di,318
   mov cx,4
   loopfornotes3:
   push ax
   call notescheck1
   pop ax
   push ax
   call notescheck2
   pop ax
   push ax
   call notescheck3
   pop ax
   push ax
   call notescheck4
   pop ax
   cmp byte [notesbool],1
   jne printnotenumber3
   mov dl,0x20
   mov dh,0x07
   mov [es:di],dx
   sub di,2
   mov byte [notesbool],0
   jmp nextnote3
   printnotenumber3:
   mov ah,0x03
   mov [es:di],ax
   sub di,2
   jmp nextnote3
   skipnote3:
   inc cx
   nextnote3:
   inc al
   loop loopfornotes3
   pop dx
   pop cx
   pop bx
   pop AX
   pop es
   ret

copyscreenforundo:
   push es
   push ds
   push ax
   push si
   push di
   push cx
   cmp byte [is_Up],1
   je scrollupcopy
   mov ax,0xb800
   mov es,ax
   mov ds,ax
   xor si,si
   mov di,16000
   cld
   mov cx,4000
   rep movsw
   jmp endcopying
   scrollupcopy:
   mov ax,0xb800
   mov es,ax
   mov ds,ax
   xor si,si
   mov di,20000
   cld 
   mov cx,2000
   rep movsw
   mov si,12000
   mov di,16000
   mov cx,2000
   rep movsw
   endcopying:
   pop cx
   pop di 
   pop si
   pop ax
   pop ds
   pop es
   ret

loadingscreenforundo:
   push es
   push ds
   push ax
   push si
   push di
   push cx
   cmp byte [is_Up],1
   je scrolldowncopy
   mov ax,0xb800
   mov es,ax
   mov ds,ax
   mov si,16000
   xor di,di
   cld
   mov cx,4000
   rep movsw
   jmp endloading
   scrolldowncopy:
   mov ax,0xb800
   mov es,ax
   mov ds,ax
   mov si,20000
   xor di,di
   cld 
   mov cx,2000
   rep movsw
   mov si,16000
   mov di,12000
   mov cx,2000
   rep movsw
   endloading:
   pop cx
   pop di 
   pop si
   pop ax
   pop ds
   pop es
   ret

rowcompletioncheck:
   push ax
   push bx
   push cx
   push si

   cmp byte [easybool],1
   jne nextlevelcheck47
   mov si, unsolved1
   nextlevelcheck47:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck48
   mov si, unsolved2
   nextlevelcheck48:
   
   cmp byte [hardbool],1
   jne nextlevelcheck49
   mov si, unsolved3
   nextlevelcheck49:
   
   mov al, [down]
   mov bh,al
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0
   xor ax,ax
   mov al,bh
   mov bl,9
   mul bl
   add si,ax
   mov cx,9
   loop_for_row_check:
   mov al,[si]
   cmp al,0
   jne end1
   inc si
   loop loop_for_row_check
   mov byte [row_completion_check],1
   call beep
   end1:
   pop si
   pop cx
   pop bx
   pop ax
   ret

colcompletioncheck:
   push ax
   push bx
   push cx
   push si

   cmp byte [easybool],1
   jne nextlevelcheck50
   mov si, unsolved1
   nextlevelcheck50:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck51
   mov si, unsolved2
   nextlevelcheck51:
   
   cmp byte [hardbool],1
   jne nextlevelcheck52
   mov si, unsolved3
   nextlevelcheck52:
      xor bx,bx
   mov al, [down]
   mov bl, [right]
   xor ax,ax
   add si,bx 
   mov cx,9
   loop_for_col_check:
   mov al,[si]
   cmp al,0
   jne end2
   add si,9
   loop loop_for_col_check
   mov byte [col_completion_check],1
   call beep
   end2:
   pop si
   pop cx
   pop bx
   pop ax
   ret

beep:
    mov ah, 0x0E       ; BIOS function to write character and beep
    mov al, 07h        ; ASCII code for beep (BEL)
    int 10h
    ret

hook:
   inc byte [c]
   mov ah, 0
   int 16h           ; Get key input
   mov bl, ah
   cmp byte [c],1
   jne sip
   mov ax,0xb800
   mov es,ax
   mov ax,0x0020
   mov di,990
   mov [es:di],ax
   sip:
   mov di, [storedi]
   cmp bl, 0x4B      ; Left arrow key
   je moveleft
   cmp bl, 0x48      ; Up arrow key
   je moveup
   cmp bl, 0x4D      ; Right arrow key
   je moveright
   cmp bl, 0x50      ; Down arrow key
   je movedown
   cmp bl, 0x1C      ; enter key
   je game
   cmp bl,0x31       ; N key
   je shownotes
   cmp bl,0x16
   je Undo
   jmp sk
 Undo:
   mov ax,500
   call generate_sound
   cmp byte [undo_check_bool],1
   je sk
   xor ax,ax
   call loadingscreenforundo
   mov ax,0xb800
   mov es,ax
   mov di,[savediforundo]
   mov ax,0x0720
   mov [es:di],ax
   mov di,[storedi]
   mov ah, 0x81
   mov al, 179
   mov [es:di],ax
   mov ax,[score_valuefordi]
   mov [score_value],ax

   cmp byte [easybool],1
   jne nextlevelcheck41
   mov si, unsolved1
   nextlevelcheck41:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck42
   mov si, unsolved2
   nextlevelcheck42:
   
   cmp byte [hardbool],1
   jne nextlevelcheck43
   mov si, unsolved3
   nextlevelcheck43:
   
   xor ax,ax
   mov ax,[save_si_for_undo]
   add si,ax
   xor ax,ax
   mov ax,[save_number_input_for_undo]
   mov [si],ax
   push ax
   call changecardnumber_for_undo
   call cardnumbers
   mov byte [undo_check_bool],1
   cmp byte [hardbool],1
   jne skipwin4
   dec byte [moveinhard]
   skipwin4:
   cmp byte [easybool],1
   jne skipwin5
   dec byte [moveineasy]
   skipwin5:
   cmp byte [mediumbool],1
   jne skipwin6
   dec byte [moveinmedium]
   skipwin6:
   jmp sk
 shownotes:
   mov ax,500
   call generate_sound
   xor ax,ax
   mov al, [down]
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0
   cmp byte [easybool],1
   jne nextlevelcheck4
   mov si, unsolved1
   nextlevelcheck4:

   cmp byte [mediumbool],1
   jne nextlevelcheck5
   mov si, unsolved2
   nextlevelcheck5:
   
   cmp byte [hardbool],1
   jne nextlevelcheck6
   mov si, unsolved3
   nextlevelcheck6:

   add si, ax
   mov bl, [si]
   cmp byte bl, 0
   je sk
   call Notes
   jmp skk
 game:
   xor ax,ax
   mov ax,500
   call generate_sound
   xor ax,ax
   mov ah, 0x81
   mov al, 179
   mov word [es:di], ax
   xor  ax,ax
   mov al, [down]
   mov bl, [right]
   mov cl, 9
   mul cl
   add al, bl
   mov ah, 0
   mov [temp_for_undo],ax
   cmp byte [easybool],1
   jne nextlevelcheck7
   mov si, unsolved1
   nextlevelcheck7:
   
   cmp byte [mediumbool],1
   jne nextlevelcheck8
   mov si, unsolved2
   nextlevelcheck8:
   
   cmp byte [hardbool],1
   jne nextlevelcheck9
   mov si, unsolved3
   nextlevelcheck9:
   
   add si, ax
   mov bl, [si]
   cmp byte bl, 0
   je e
   mov [temp2_for_undo],bl
   int 16h
   add bl, 0x30
   cmp al, bl
   jne mn
   push bx
   call changecardnumber
   call cardnumbers

   call copyscreenforundo
   mov dx,[storedi]
   mov [savediforundo],dx
   mov dx,[score_value]
   mov [score_valuefordi],dx
   mov ah,0
   xor dx,dx
   mov dx,[temp_for_undo]
   mov [save_si_for_undo],dx
   xor dx,dx
   mov dx,[temp2_for_undo]
   mov [save_number_input_for_undo],dx
   
   mov byte [si],0      ; to avoid reinput in that column
   mov ah, 0x05
   xor si, si
   mov si, di
   add si, 2
   mov [es:si], ax
   call update_score
   cmp byte [hardbool],1
   jne skipwin1
   inc byte [moveinhard]
   skipwin1:
   cmp byte [easybool],1
   jne skipwin2
   inc byte [moveineasy]
   skipwin2:
   cmp byte [mediumbool],1
   jne skipwin3
   inc byte [moveinmedium]
   skipwin3:
   cmp byte [is_Up],1
   je skipprint
   call print_score
   skipprint:
   mov ax,0x0720
   mov word [es:di], ax
   call rowcompletioncheck
   cmp byte [row_completion_check],1
   je skip_sound
   call colcompletioncheck
   cmp byte [col_completion_check],1
   je skip_sound  
   mov ax,65535
   call generate_sound
   skip_sound:
   mov byte [row_completion_check],0
   mov byte [col_completion_check],0
   mov byte [undo_check_bool],0
   call checkwin
   e:
   mov ah, 0x82
   mov al, 179
   mov word [es:di], ax
   jmp sk
 moveleft:
   mov ax,500
   call generate_sound
   xor ax,ax
   mov cl,[left]
   cmp cl,[right]
   jge sk
    mov ax, 0x0020
    mov [es:di], ax
    sub di, 12
    mov ax, 0xb800
    mov es, ax
    mov ah, 0x82
    mov al, 179
    mov word [es:di], ax
    mov [storedi], di
    inc byte [left]
    dec byte [right]
    jmp sk
 moveright:
    mov ax,500
    call generate_sound
    xor ax,ax
    cmp byte [right],8
    je sk
    mov ax, 0x0020
    mov [es:di], ax
    add di, 12
    mov ax, 0xb800
    mov es, ax
    mov ah, 0x82
    mov al, 179
    mov word [es:di], ax
    mov [storedi], di
    inc byte [right]
    dec byte [left]
    jmp sk
 moveup:
    mov ax,500
    call generate_sound
    xor ax,ax
    mov cl,[up]
    cmp cl,[down]
    jge sk

    cmp byte [cs:is_Up],1
    jne m
    cmp byte [up],-5
    jne m
    call scrolldown
    mov byte [cs:is_Up],0
    call printmitakecount
    call print_score
    add di,4000
    m:
    mov ax, 0x0020
    mov [es:di], ax
    sub di, 640
    mov ax, 0xb800
    mov es, ax
    mov ah, 0x82
    mov al, 179
    mov word [es:di], ax
    mov [storedi], di
    inc byte [up]
    dec byte [down]
    jmp sk

 movedown:
    mov ax,500
    call generate_sound
    xor ax,ax
    cmp byte [down],8
    je sk
    cmp byte [cs:is_Up],0
    jne n
    cmp byte [down],4
    jne n
    mov ax,0x0020
    mov [es:di],ax
    call scrollup
    mov byte [cs:is_Up],1
    sub di,4000
    n:
    mov ax, 0x0020
    mov [es:di], ax
    add di, 640
    mov ax, 0xb800
    mov es, ax
    mov ah, 0x82
    mov al, 179
    mov word [es:di], ax
    mov [storedi], di
    inc byte [down]
    dec byte [up]
    jmp sk
 sk:
      mov ah, 0x82
   mov al, 179
   mov word [es:di], ax
   skk:
    iret
 mn:
   mov ah, 0x82
   mov al, 179
   mov word [es:di], ax
   inc byte [mistakecount]
   call printmitakecount
   mov ax,1000
   call generate_sound
   iret

cursor:
   push es
   push ax
   push di
   mov ax,0xb800
   mov es,ax
   mov ah,0x82
   mov al,179
   mov di,990
   mov [es:di],ax
   mov [storedi],di
   mov dx,di
   pop di
   pop AX
   pop es
   ret

display_minutes:
    push bp
    mov bp, sp
    push es
    push ax
    push bx
    push cx
    push dx
    push di

    mov ax, 0xb800
    mov es, ax
    mov al,":"
    mov ah,0x04
    cmp byte [endbool],1
    je skipttt
    cmp byte [winbool],1
    jne goo
    skipttt:
    mov [es:2216],ax
    jmp gooo
    goo:
    mov [es:470],ax
    gooo:
    mov ax, [bp+4]
    mov bx, 10
    mov cx, 0

 next_min_digit:
    mov dx, 0
    div bx
    add dl, 0x30
    push dx
    inc cx
    cmp ax, 0
    jnz next_min_digit

    cmp byte [endbool],1
    je skipto
    cmp byte [winbool],1
    jne skipt
    skipto:
    mov di,2212
    jmp min_print_loop
    skipt:
    mov di, 466

 min_print_loop:
    pop dx
    cmp dl,10
    mov dh, 0x04
    mov [es:di], dx
    add di, 2
    dec cx
    jnz min_print_loop

    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    pop es
    pop bp
    ret 2

display_seconds:
    push bp
    mov bp, sp
    push es
    push ax
    push bx
    push cx
    push dx
    push di

    mov ax, 0xb800
    mov es, ax
    mov ax, [bp+4]
    mov bx, 10
    mov cx, 0

    cmp ax, 0
    jne next_sec_digit
    mov dl, 0x20
    push dx
    inc cx

 next_sec_digit:
    mov dx, 0
    div bx
    add dl, 0x30
    push dx
    inc cx
    cmp ax, 0
    jnz next_sec_digit

    cmp byte [endbool],1
    je skiptttt
    cmp byte [winbool],1
    jne skiptt
    skiptttt:
    mov di,2218
    jmp sec_print_loop
    skiptt:
    mov di, 472

 sec_print_loop:
    pop dx
    mov dh, 0x04
    mov [es:di], dx
    hell:
    cmp dl, 59
    add di, 2
    dec cx
    jnz sec_print_loop

    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    pop es
    pop bp
    ret 2

time_interrupt_handler:
    push ax
    push bx
    push cx
    push dx
	
	cmp byte[cs:endbool],1
	je no_tick_increment
	
	cmp byte[cs:winbool],1
	je no_tick_increment
	
    inc byte [cs:tick_counter]
    mov al, [cs:tick_counter]
    cmp al, 18
    jb no_tick_increment
    xor al, al
    mov [cs:tick_counter], al
    inc word [cs:seconds]
    mov ax, [cs:seconds]
    mov word [storetimesec],ax
    cmp ax, 60
    jl no_min_increment
    inc word [cs:minute]
    mov ax,[cs:minute]
    mov word [storetimemin],ax
    xor ax, ax
    mov word [cs:seconds], ax
 no_min_increment:

    cmp byte [is_Up],1
    je no_tick_increment
    cmp byte [winbool],1
    je no_tick_increment
    cmp byte [endbool],1
    je no_tick_increment


    push word [cs:minute]
    call display_minutes
    push word [cs:seconds]
    call display_seconds
 no_tick_increment:
    mov al, 0x20
    out 0x20, al
    pop dx
    pop cx
    pop bx
    pop ax
    iret

main_screen:
   call clrscr
   call border
   call print_sudoko
   call print_score_label
   call print_mistakes
   call print_t
   call Grid
   call numbers
   call cards
   call undo_button
   call notes_button
   call cursor
   call print_level_label
   xor ax, ax
   mov es, ax
   cli
   mov word [es:8*4], time_interrupt_handler
   mov [es:8*4+2], cs
   sti
   cli
   xor ax,ax
   mov es, ax
   mov word [es:80h*4], hook
   mov [es:80h*4+2], cs
   sti
   mainloop:
   int 80h
   jmp mainloop
   ret
   
start:
   call clrscr_start
   call startscreen
   l:
   mov ah,0h
   int 16h
   cmp al,0x0D    
   jne l
   call clrscr_start
   call print_choose_level
   call chooselevel
   call clrscr_start
   call HOWTOPLAY
   call main_screen
   endeverything:
   mov ax,0x4c00
   int 21h