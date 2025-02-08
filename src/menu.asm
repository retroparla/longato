; Menu principal con la animacion del gato y creditos
MenuPrincipal:


   ld HL, #C000
   ld BC, TEXTO_MENU
   call PintaTexto

   call EsperaTecla
   ret
