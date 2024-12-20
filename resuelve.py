# Pathfinder

import copy

def Pathfinder(map, x, y, tileCounter, movs) :
   global numSolutions, solutions

   blocked = True

   for i in map :
      print(i)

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
      print("LEFT")
      newMovs.append("LEFT")
      if tileCounter2 == 0 :
         print("*** SOLUCION ***")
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
      print("RIGHT")
      newMovs.append("RIGHT")
      if tileCounter2 == 0 :
         print("*** SOLUCION ***")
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
      print("UP")
      newMovs.append("UP")
      if tileCounter2 == 0 :
         print("*** SOLUCION ***")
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
      print("DOWN")
      newMovs.append("DOWN")
      if tileCounter2 == 0 :
         print("*** SOLUCION ***")
         numSolutions = numSolutions + 1
         solutions.append(newMovs)
         return
      else :
         Pathfinder( newMap, x, yy, tileCounter2, newMovs )                           


   if blocked : 
      print("BLOCKED")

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

map = [[1,1,1,1,1,1,1,1,1],
       [1,0,0,1,0,0,0,1,1],
       [1,0,0,0,0,1,0,0,1],
       [1,0,1,0,0,0,0,0,1],
       [1,0,0,0,1,0,0,0,1],
       [1,1,0,0,1,0,0,0,1],
       [1,1,0,0,0,0,0,0,1],
       [1,1,0,0,0,0,0,0,1],       
       [1,1,1,1,1,1,1,1,1]]

xInit = 6
yInit = 4
tileCounter = GetEmptyTiles(map) - 1
numSolutions = 0
map[yInit][xInit] = 1
movs = []
solutions = []

Pathfinder( map, xInit, yInit, tileCounter, movs )

print( "Solutions: ", numSolutions )
for row in solutions:
   print(row)

