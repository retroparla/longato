PALETA:

   DB COLOR_PASTEL_MAGENTA, COLOR_BLACK, COLOR_BRIGHT_RED, COLOR_BRIGHT_WHITE
   DB COLOR_RED, COLOR_WHITE, COLOR_PINK, COLOR_BRIGHT_YELLOW
   DB COLOR_BRIGHT_CYAN, COLOR_BLUE, COLOR_BRIGHT_BLUE
   DB COLOR_GREEN, COLOR_BRIGHT_GREEN, COLOR_ORANGE, COLOR_CYAN, COLOR_PASTEL_GREEN

TABLA_SCANLINES DS LINEAS_POR_PANTALLA*2 ; Direcciones de inicio de cada linea de pantalla

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

ORG #7F00   ; Alineamos la tabla de mascaras a 256 bytes para acelerar la busqueda
               ;    0    1    2    3    4    5    6    7    8    9    A    B    C    D    E    F
TABLA_MASCARAS DB #FF, #AA, #55, #00, #AA, #AA, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 0
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 1
               DB #55, #00, #55, #00, #00, #00, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 2
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 3
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 4
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 5
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 6
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 7
               DB #55, #00, #55, #00, #00, #00, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 8
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 9
               DB #55, #00, #55, #00, #00, #00, #00, #00, #00, #00, #55, #00, #00, #00, #00, #00   ; A
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; B
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; C
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; D
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; E
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; F