module Dolgozat where

isBetween :: Int -> Int -> Int -> Bool
isBetween lo hi x = lo <= x && x <= hi

minMax :: Int -> Int -> (Int, Int)
minMax a b | a > b = (b, a) | otherwise = (a, b)

sumTo :: Int -> Int
sumTo n 
    | n <= 0 = 0
    | otherwise = n + sumTo (n - 1)

countDown :: Int -> [Int]
countDown n | n <= 0 = [] | otherwise = n : countDown (n - 1)

evenSquares :: Int -> [Int]
evenSquares n = [x * x | x <- [1..n], even x]

pairsWithSum :: Int -> [(Int, Int)]
pairsWithSum n = [(a, b) | a <- [1..n], b <- [a..n], a + b == n ]

sumList :: [Int] -> Int
sumList [] = 0
sumList (l:ls) = l + sumList ls

doubleEach :: [a] -> [a]
doubleEach [] = []
doubleEach (l:ls) = l : l : doubleEach ls



allPositive :: [Int] -> Bool
allPositive = all (>0)

shortWords :: String -> [String]
shortWords s = filter (\w -> length w <= 3) (words s)


test :: [Bool]
test = [
    isBetween 1 5 3,
    isBetween 1 5 1,
    not (isBetween 1 5 9),
    minMax 4 2 == (2, 4), 
    minMax 1 7 == (1, 7), 
    minMax 3 3 == (3, 3),
    sumTo 0 == 0, 
    sumTo 1 == 1, 
    sumTo 4 == 10, 
    sumTo 10 == 55,
    countDown 3 == [3, 2, 1],
    countDown 1 == [1],
    countDown 0 == [],
    sumList [] == 0,
    sumList [1, 2, 3] == 6,
    sumList [-1, 1, 5] == 5,
    allPositive []
    ]