PALETA:
   ; Color transparente para los sprites con mascara (17)
   DB COLOR_PASTEL_MAGENTA 
   ; Colores del gato (26, 25, 24, 15, 16, 0)
   DB COLOR_BRIGHT_WHITE, COLOR_PASTEL_YELLOW, COLOR_BRIGHT_YELLOW, COLOR_ORANGE, COLOR_PINK, COLOR_BLACK
   ; Color de las sombras de los tiles (3)
   DB COLOR_RED
   ; Color de fondo (19)
   DB COLOR_SEA_GREEN
   DB COLOR_BRIGHT_BLUE, COLOR_MAGENTA
   DB COLOR_MAUVE, COLOR_BRIGHT_RED, COLOR_PURPLE, COLOR_BRIGHT_MAGENTA, COLOR_GREEN

; Posibles colores para el suelo. Varia con cada pantalla.
COLORES_FONDO DB COLOR_PASTEL_CYAN, COLOR_PASTEL_GREEN, COLOR_LIME, COLOR_BRIGHT_CYAN, COLOR_SEA_GREEN, COLOR_BRIGHT_GREEN, COLOR_PASTEL_YELLOW, COLOR_PURPLE

TABLA_SCANLINES DS LINEAS_POR_PANTALLA*2 ; Direcciones de inicio de cada linea de pantalla

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

; Estado actual de las teclas pulsadas
; Bits: (MSB) N/A, ENTER, ESC, FIRE, RIGHT, LEFT, DOWN, UP (LSB)
TECLAS_PULSADAS DB 0

; Direcciones de los tiles del escenario
TABLA_TILES    DW Tile_0, Tile_1, Tile_2, Tile_3, Tile_4, Tile_5, Tile_6, Tile_7

; Posicion actual del gato
GATO_Y      DB 2
GATO_X      DB 3
; Posicion del gato en el siguiente frame
GATO_Y_NEXT DB 2
GATO_X_NEXT DB 3

; Indica si el gato esta parado o esta moviendose (y en que direccion)
GATO_MUEVE  DB 0  ; DIR_STOP, DIR_UP, DIR_DOWN, DIR_LEFT, DIR_RIGHT
GATO_MUEVE_NEXT   DB 0

; 1 si el gato esta bloqueado y debemos reiniciar la pantalla, 0 en otro caso
GAME_OVER   DB 0

; Puntero a la definicion de la pantalla actual
PANTALLA    DW Pantalla1

; Lista de punteros a las pantalla
LISTA_PANTALLAS DW Pantalla1, Pantalla2, Pantalla3, Pantalla4, Pantalla5, Pantalla6, Pantalla7, Pantalla8, Pantalla9, Pantalla10
                DW Pantalla11, Pantalla12, Pantalla13, Pantalla14, Pantalla15, Pantalla16, Pantalla17, Pantalla18, Pantalla19, Pantalla20

; Numero de pantalla actual
PANTALLA_NUM      DB 0

; Numero de pantalla actual en BCD (para el marcador)
PANTALLA_NUM_BCD  DB 0

; Buffer donde se copia la pantalla actual para ir modificandola segun avanza el gato
PANTALLA_BUFFER DS MAX_COLUMNAS*MAX_FILAS

; Contador de frames para reducir la velocidad a 25Hz
CONTADOR_FRAMES DB 0

; 0 si no hay tecla pulsada, 1 si hay tecla pulsada
TECLA_PULSADA DB 0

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