#!/usr/bin/bash

# PALETA="17,26,16,11,6,24,9,25,4,3,15,18,1,20,13,0"

# # Genera el asm correspondiente a los sprites de Alvaro y Laura
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gJugadores -abn -bn Jugador -nt -h 16 -w 8 data/jugadores.png

# # Genera el asm correspondiente a los enemigos
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gEnemigos -abn -bn Enemigo -nt -h 16 -w 8 data/enemigos.png

# # Genera el asm correspondiente a los tiles del escenario
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gTiles -abn -bn Tile -h 8 -w 8 data/tiles.png

# # Genera el asm correspondiente a los numeros y caras del marcador
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gMarcador -abn -bn Marcador -h 16 -w 8 data/marcador.png

# # Genera el asm correspondiente al resto de objetos que pueden aparecer
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gObjetos -abn -bn Objeto -h 8 -w 8 data/objetos.png

# # Genera el asm correspondiente a la fuente para letras y numeros
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gFuente -abn -bn Fuente -h 8 -w 8 data/fuente.png



# Ensambla todo
echo "Ensamblando todo..."
cd src
pasmo main.asm ../longcat.bin ../longcat.symbol
echo "Creando imagen DSK..."
cd ..
iDSK longcat.dsk -n
iDSK longcat.dsk -i longcat.bin -e 100 -c 100 -t 1

echo "¡HECHO!"