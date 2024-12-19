PALETA:

   DB COLOR_PASTEL_MAGENTA, COLOR_BRIGHT_WHITE, COLOR_PASTEL_YELLOW, COLOR_BRIGHT_YELLOW
   DB COLOR_ORANGE, COLOR_PINK, COLOR_BLACK, COLOR_SEA_GREEN
   DB COLOR_BRIGHT_BLUE, COLOR_RED, COLOR_MAGENTA
   DB COLOR_MAUVE, COLOR_BRIGHT_RED, COLOR_PURPLE, COLOR_BRIGHT_MAGENTA, COLOR_GREEN

TABLA_SCANLINES DS LINEAS_POR_PANTALLA*2 ; Direcciones de inicio de cada linea de pantalla

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

; Direcciones de la memoria de video de cada una de las 6 filas de tiles
TABLA_TILES    DB #C000, #C140, #C280, #C3C0, #C500, #C640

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