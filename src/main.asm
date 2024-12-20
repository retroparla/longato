org   #100 

INCLUDE "constantes.asm"

InicioCodigo:
   di ; Deshabilita interrupciones y el firmware del CPC

   ld SP, TABLA_MASCARAS      ; Pila debajo de la tabla de mascaras
   ld BC, #C9FB      ; 0038 EI + RET
   ld (#38), BC
 
   ; Inicializacion paleta, borde, modo de video
   ld HL, PALETA
   ld B, 16
   call ColoresPaleta

   call TablaScanlines

   ld A, 0  
   call ModoPantalla

   ; El color del borde debe coincidir con el fondo de pantalla
   ld A, #FC   ; Verde   
   call LimpiaPantalla

   ld A, COLOR_SEA_GREEN
   call ColorBorde

   ; Pinta los tiles de la pantalla
   ld DE, (PANTALLA)
   call PintaPantalla

   ; ; Pinta el gato
   ; ld D, 1
   ; ld E, 1
   ; call PintaGato

   ; ld D, 4
   ; ld E, 5
   ; call PintaGato

IniciaJuego:


   ; Instalamos nuestra rutina de servicio de interrupciones
   ; justo después del VSync
   di 
   call VSync
   ld A, #C3         ; JP
   ld (#38), A       ; 0038 JP
   ld HL, Interrupcion0      
   ld (#39), HL      ; 0038 JP Int0
   ei    ; Restaura interrupciones

Loop: 
   jp NZ, Loop


INCLUDE "graficos.asm"
INCLUDE "teclado.asm"
INCLUDE "pantalla.asm"
INCLUDE "interrupciones.asm"
INCLUDE "variables.asm"
INCLUDE "gTiles.asm"
INCLUDE "gGato.asm"
INCLUDE "pantallas.asm"
