; ***********************************************************
; BloqueXY: devuelve en A el tile de la pantalla actual 
; que esta en la posicion dada por las coordenadas(D,E)
; DE: coordenadas X,Y del tile
; ***********************************************************
BloqueXY:
      ld HL, (PANTALLA)    ; Puntero a la pantalla actual
      ; Para llegar al tile pedido, HL = HL + E*MAX_COLUMNAS + D 
      ld C, D     ; Guardamos D
      ld B, MAX_COLUMNAS
      ld D, 0
BloqueXY_Bucle:      
      add HL, DE     ; HL = HL + E*MAX_COLUMNAS
      djnz BloqueXY_Bucle
      ld E, C
      add HL, DE     ; HL = HL + D 
      ld A, (HL)
      ret

; ***********************************************************
; PonBloqueXY: modifica el valor de la casilla (D,E) 
; DE: coordenadas X,Y del tile
; A: tipo de tile 
; ***********************************************************
PonBloqueXY:
      ld HL, (PANTALLA)    ; Puntero a la pantalla actual
      ; Para llegar al tile pedido, HL = HL + E*MAX_COLUMNAS + D 
      ld C, D     ; Guardamos D
      ld B, MAX_COLUMNAS
      ld D, 0
PonBloqueXY_Bucle:      
      add HL, DE     ; HL = HL + E*MAX_COLUMNAS
      djnz PonBloqueXY_Bucle
      ld E, C
      add HL, DE     ; HL = HL + D 
      ld (HL), A
      ret