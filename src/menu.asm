; Menu principal con la animacion del gato y creditos
MenuPrincipal:

      ; El color del fondo depende del numero de la pantalla
   call ColorFondo

   ; Vamos leyendo las posiciones guardadas en ANIM_MENU_X y ANIM_MENU_Y
   ; para ir moviendo el gato alrededor de la pantalla.

   ld B, 0     ; C = Indice a la primera posicion de los array 
   ld C, 0
   push BC

   ; Empezamos pintando el cuerpo del gato (ANIM_MENU_ESTADO=1)
   ld A, 1
   ld (ANIM_MENU_ESTADO), A

MenuPrincipal_Bucle: 
   call VSync

   pop BC      ; Recupera indice a la lista de posiciones

   ; Primero borramos la anterior cabeza o pintamos cuerpo
   ; dependiendo del valor de ANIM_MENU_ESTADO
   ld HL, ANIM_MENU_X ; Puntero al array de posiciones X
   add HL, BC
   ld D, (HL)     ; Posicion X en D
   ld HL, ANIM_MENU_Y
   add HL, BC
   ld E, (HL)     ; Posicion Y en E
   push BC        ; Guardar coordenadas
   ld A, (ANIM_MENU_ESTADO)   ; Pinta (1) o borra (0)?
   cp 1           
   jr Z, MenuPrincipal_PintaCuerpo
   ld BC, Gato_09  ; Borramos cuerpo
   jr MenuPrincipal_PintaBloque

MenuPrincipal_PintaCuerpo:
   ; Sacamos el sprite del cuerpo a pintar del array ANIM_MENU_CUERPO
   ld HL, ANIM_MENU_CUERPO
   add HL, BC
   ld C, (HL)
   ld B, 0
   ld HL, Gatotileset
   add HL, BC
   add HL, BC     ; x2 porque son punteros (2 bytes)
   ld C, (HL)
   inc HL
   ld B, (HL)
MenuPrincipal_PintaBloque:
   call PintaBloque

   ; Incrementamos la posicion para pintar la cabeza
   pop BC         ; Recuperamos la posicion donde hemos borrado o pintado el cuerpo
   inc C          ; Siguiente posicion en los arrays ANIM_MENU_X/Y
   ld A, C
   ; Si ya hemos hecho todo el recorrido, reseteamos las coordenadasBC
   cp ANIM_MENU_FRAMES 
   jr NZ, MenuPrincipal_PintaGato
   ld C, 0
   ; Alternamos entre pintar cuerpo (1) o borrar cuerpo (0)
   ld A, (ANIM_MENU_ESTADO)
   xor 1                ; 0 -> 1, 1 -> 0
   ld (ANIM_MENU_ESTADO), A   

MenuPrincipal_PintaGato:
   ld HL, ANIM_MENU_X ; Puntero al array de posiciones X
   add HL, BC
   ld D, (HL)     ; Posicion X en D
   ld HL, ANIM_MENU_Y
   add HL, BC
   ld E, (HL)     ; Posicion Y en E
   push BC
   ld BC, Gato_00
   call PintaBloque
    
   ; Textos en pantalla
   ld HL, #C230 + 26
   ld BC, TEXTO_MENU
   call PintaTexto

   ; Esperamos la pulsacion de una tecla para salir 
   ld B, 0
   ld C, 200   ; Numero de veces que comprueba el teclado
   call EsperaTecla
   cp 0        ; Ninguna tecla pulsada
   jp Z, MenuPrincipal_Bucle

   pop BC
   ret
