### Résultat attendu
![resultat_de_lexecution_du_programme](resultat.png)

### Programme principal 
``` assembly
-a2000
1-  CALL 1400
2-  MOV DX,100
3-  CALL 1000
4-  CALL 1100
5-  MOV DX,200
6-  CALL 1000
7-  CALL 1300
8-  MOV CX,8
9-  RCL AL,1
10- MOV BL,0
11- ADC BL,30
12- CALL 1200
13- LOOP 9 # miverina eo amn'ny RCL AL,1
14- CALL 1100
15- MOV DX,300
16- CALL 1000
17- CALL 1300
18- MOV CX,8
19- RCL AH,1
20- MOV BL,0
21- ADC BL,30
22- CALL 1200
23- LOOP 19 # miverina eo amin'ny RCL AH,1
24- INT 20
25- NOP
```

### Mettre les chaines de caractere en memoire
```assembly
-a100
DB "RESULTATS de la division entre 375 et 8 : $"
```

```assembly
-a200
DB "QUOTIENT = $"
```

```assembly
-a300
DB "RESTE = $"
```

### Sous programme qui affiche les chaine de caractère a l'ecran
```assembly
-a1000
1-  PUSH AX
2-  MOV AH,09
3-  INT 21
4-  POP AX
5-  RET
```

### Sous programme qui effectue le saut de ligne
```assembly
-a1100
1-  PUSH AX
2-  PUSH DX
3-  MOV DL,0D
4-  MOV AH,02
5-  INT 21
6-  MOV DL,0A
7-  MOV AH,02
8-  INT 21
9-  POP DX
10- POP AX
11- RET
```

### Sous programme qui affiche les caractères à l'ecran
```assembly
-a1200
1-  PUSH AX
2-  PUSH DX
3-  MOV DL,BL
4-  MOV AH,02
5-  INT 21
6-  POP DX
7-  POP AX
8-  RET
```

### Sous programme qui effectue la division
```assembly
-a1300
1-  MOV BL,08
2-  MOV AX,0375
3-  DIV BL
4-  RET
```

### Sous programme qui efface l'ecran
```assembly
-a1400
1-  MOV AL,00
2-  MOV AH,06
3-  MOV BH,07
4-  MOV CX,0000
5-  MOV DH,24
6-  MOV DL,79
7-  INT 10
8-  RET
```