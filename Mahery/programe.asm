# Programme principal 
-a2000
CALL 1400
MOV DX,0100
CALL 1000
CALL 1100
MOV DX,0200
CALL 1000
CALL 1300
MOV CX,0008
RCL AL,1
MOV BL,00
ADC BL,30
CALL 1200
LOOP 11 # miverina eo amn'ny RCL AL,1
CALL 1100
MOV DX,0300
CALL 1000
CALL 1300
MOV CX,0008
RCL AH,1
MOV BL,00
ADC BL,30
CALL 1200
LOOP 21 # miverina eo amin'ny RCL AH,1
INT 20
NOP

# Mametraka anile chaine de caractere
-a100
DB "RESULTATS de la division entre 375 et 8 : $"

-a200
DB "QUOTIENT = $"

-a300
DB "RESTE = $"

# Sous programme qui affiche les chaine de caractère a l'ecran
-u1000
PUSH AX
MOV AH,09
INT 21
POP AX
RET

# Sous programme qui effectue le saut de ligne
-u1100
PUSH AX
PUSH DX
MOV DL,0D
MOV AH,02
INT 21
MOV DL,0A
MOV AH,02
INT 21
POP DX
POP AX
RET

# Sous programme qui affiche les caractères à l'ecran
-a1200
PUSH AX
PUSH DX
MOV DL,BL
MOV AH,02
INT 21
POP DX
POP AX
RET

# Sous programme qui effectue la division
-u1300
MOV BL,08
MOV AX,0375
DIV BL
RET

# Sous programme qui efface l'ecran
-u1400
MOV AL,00
MOV AH,06
MOV BH,07
MOV CX,0000
MOV DH,24
MOV DL,79
INT 10
RET
