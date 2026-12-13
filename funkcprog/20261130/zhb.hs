module Dolgozat where

isOutside :: Int -> Int -> Int -> Bool
isOutside lo hi x = x < lo || x > hi 

maxMin :: Int -> Int -> (Int, Int)
maxMin a b | a > b = (a, b)
    | otherwise = (b, a)

sumSquares :: Int -> Int
sumSquares n | n <= 0 = 0
sumSquares n = (n * n) + sumSquares(n - 1)

countDownBy2 :: Int -> [Int]
countDownBy2 n | n <= 0 = []
countDownBy2 n = n : countDownBy2(n-2)

oddCubes :: Int -> [Int]
oddCubes n = [x*x*x | x <- [1..n], odd x]

pairsWithProduct :: Int -> [(Int, Int)]
pairsWithProduct n = [(a, b) | a <- [1..n], b <- [a..n],  1 <= a && a <= b  && b<= n && a * b == n]

productList :: [Int] -> Int
productList [] = 1
productList (x:xs) = x * productList xs

tripleEach :: [a] -> [a]
tripleEach [] = []
tripleEach (x:xs) = x : x : x : tripleEach(xs)

longWords :: String -> [String]
longWords s = filter ((>= 5) . length) (words s)

anyNegative :: [Int] -> Bool
anyNegative l = any (< 0) l

test :: [Bool]
test =
  [ 
    isOutside 1 5 9,
    maxMin 4 2 == (4, 2),
    sumSquares 3 == 14,
    countDownBy2 6 == [6, 4, 2],
    oddCubes 6 == [1, 27, 125],
    pairsWithProduct 9 == [(1, 9), (3, 3)],
    productList [2, 3, 4] == 24,
    tripleEach [1, 2] == [1, 1, 1, 2, 2, 2],
    longWords "a quick brown fox" == ["quick", "brown"],
    anyNegative [1, -2, 3]
  ]