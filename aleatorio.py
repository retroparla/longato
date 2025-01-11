# Pathfinder

import copy
import random

def Pathfinder(map, x, y, tileCounter, movs) :
   global numSolutions, solutions, numBloqueos

   blocked = True

   # for i in map :
   #    print(i)

   if map[y][x-1] == 0 :
      xx = x
      newMap = copy.deepcopy(map)
      newMovs = copy.deepcopy(movs)
      blocked = False
      xx = xx - 1
      tileCounter2 = tileCounter - 1
      newMap[y][xx] = 1
      while newMap[y][xx-1] == 0 :
         xx = xx - 1
         tileCounter2 = tileCounter2 - 1
         newMap[y][xx] = 1
      # print("LEFT")
      newMovs.append("LEFT")
      if tileCounter2 == 0 :
         # print("*** SOLUCION ***")
         numSolutions = numSolutions + 1
         solutions.append(newMovs)
         return
      else :
         Pathfinder( newMap, xx, y, tileCounter2, newMovs )

   if map[y][x+1] == 0 :
      xx = x
      newMap = copy.deepcopy(map)
      newMovs = copy.deepcopy(movs)
      blocked = False
      xx = xx + 1
      tileCounter2 = tileCounter - 1
      newMap[y][xx] = 1
      while newMap[y][xx+1] == 0 :
         xx = xx + 1
         tileCounter2 = tileCounter2 - 1
         newMap[y][xx] = 1
      # print("RIGHT")
      newMovs.append("RIGHT")
      if tileCounter2 == 0 :
         # print("*** SOLUCION ***")
         numSolutions = numSolutions + 1
         solutions.append(newMovs)
         return
      else :
         Pathfinder( newMap, xx, y, tileCounter2, newMovs )

   if map[y-1][x] == 0 :
      yy = y
      newMap = copy.deepcopy(map)
      newMovs = copy.deepcopy(movs)
      blocked = False
      yy = yy - 1
      tileCounter2 = tileCounter - 1
      newMap[yy][x] = 1
      while newMap[yy-1][x] == 0 :
         yy = yy - 1
         tileCounter2 = tileCounter2 - 1
         newMap[yy][x] = 1
      # print("UP")
      newMovs.append("UP")
      if tileCounter2 == 0 :
         # print("*** SOLUCION ***")
         numSolutions = numSolutions + 1
         solutions.append(newMovs)
         return
      else :
         Pathfinder( newMap, x, yy, tileCounter2, newMovs )

   if map[y+1][x] == 0 :
      yy = y
      newMap = copy.deepcopy(map)
      newMovs = copy.deepcopy(movs)
      blocked = False
      yy = yy + 1
      tileCounter2 = tileCounter - 1
      newMap[yy][x] = 1
      while newMap[yy+1][x] == 0 :
         yy = yy + 1
         tileCounter2 = tileCounter2 - 1
         newMap[yy][x] = 1
      # print("DOWN")
      newMovs.append("DOWN")
      if tileCounter2 == 0 :
         # print("*** SOLUCION ***")
         numSolutions = numSolutions + 1
         solutions.append(newMovs)
         return
      else :
         Pathfinder( newMap, x, yy, tileCounter2, newMovs )                           


   if blocked : 
      numBloqueos = numBloqueos + 1

def GetEmptyTiles(map) :
   count = 0
   for row in map :
      for element in row :
         if element == 0 :
            count += 1
   return count

# map = [[1,1,1,1,1,1,1,1,1],
#        [1,1,1,1,1,0,0,0,1],
#        [1,0,0,0,0,0,0,0,1],
#        [1,0,0,1,0,0,0,0,1],
#        [1,0,0,0,1,0,0,0,1],       
#        [1,0,1,0,0,0,1,0,1],
#        [1,0,0,0,0,0,0,0,1],
#        [1,0,0,1,1,0,0,1,1],
#        [1,1,1,1,1,1,1,1,1]]

# map = [[1,1,1,1,1,1,1,1,1,1,1,1],
#        [1,0,0,0,0,0,0,0,0,0,0,1],
#        [1,0,0,0,0,0,0,0,0,0,0,1],
#        [1,0,0,0,0,0,0,0,0,0,0,1],
#        [1,0,0,0,0,0,1,0,0,0,0,1],
#        [1,0,0,0,0,0,0,0,0,0,0,1],
#        [1,0,0,0,1,1,0,0,0,0,0,1],
#        [1,1,1,1,1,1,1,1,1,1,1,1]]

# A partir de un mapa vacio, coloca aleatoriamente X bloques
# y busca alguna solucion posible.

map = [[1,1,1,1,1,1,1,1,1,1,1,1],
       [1,1,0,0,0,0,0,0,0,0,0,1],
       [1,0,0,0,0,0,0,0,0,0,0,1],
       [1,0,0,0,0,0,0,0,0,0,0,1],
       [1,0,0,0,0,0,0,0,0,0,0,1],
       [1,0,0,0,0,0,0,0,0,0,0,1],
       [1,0,0,0,0,0,0,0,0,0,0,1],     
       [1,1,1,1,1,1,1,1,1,1,1,1]]

numBloques = 0
rows = len(map)
cols = len(map[0])

while True :
   # Copia el mapa original vacio
   randomMap = copy.deepcopy(map)

   # Coloca numBloques aleatoriamente
   colocados = 0
   while colocados < numBloques :
      randX = random.randint(0, cols-1)
      randY = random.randint(0, rows-1)
      if randomMap[randY][randX] == 0 :
         randomMap[randY][randX] = 1
         colocados = colocados + 1

   for r in range(rows):
      for c in range(cols):
         if randomMap[r][c] == 0:
            xInit = c
            yInit = r
            tileCounter = GetEmptyTiles(randomMap) - 1
            numSolutions = 0
            numBloqueos = 0
            newMap = copy.deepcopy(randomMap)
            newMap[yInit][xInit] = 1
            movs = []
            solutions = []

            Pathfinder( newMap, xInit, yInit, tileCounter, movs )

            if numSolutions > 0 :
               print()
               for i in randomMap :
                  print(i)
               print( "Posicion inicial: [", xInit, ",", yInit,"]: ")
               for row in solutions:
                  print( "Movimientos: ", len(row))
                  print(row)
               print("Bloqueos: ", numBloqueos)
