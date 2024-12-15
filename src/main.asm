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

   ld A, #C0   ; Negro   
   call LimpiaPantalla

   ld A, #54
   call ColorBorde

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
INCLUDE "interrupciones.asm"
INCLUDE "variables.asm"
