module Lib where
import System.Exit
import Text.Printf

remove :: String -> String -> String
remove y xs = [ x | x <- xs, not (x `elem` y) ]

substring :: String -> String -> Bool
substring (x:xs) [] = False
substring xs ys
    | prefix xs ys = True
    | substring xs (tail ys) = True
    | otherwise = False

prefix :: String -> String -> Bool
prefix [] ys = True
prefix (x:xs) [] = False
prefix (x:xs) (y:ys) = (x == y) && prefix xs ys
