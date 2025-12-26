module ParseExpr where
import System.Exit
import Lib
import Text.Printf
import Text.Read
import Data.List
import Data.List.Split

opp "^" = 4
opp "*" = 3
opp "/" = 3
opp "+" = 2
opp "-" = 2

type Data = (Bool, Float, String)



greaterthan :: String -> String -> Bool
greaterthan op1 op2 = opp op1 > opp op2

equal :: String -> String -> Bool
equal op1 op2 = opp op1 == opp op2

splitOnAnyOf :: Eq a => [[a]] -> [a] -> [[a]]
splitOnAnyOf ds xs = foldl' (\ys d -> ys >>= splitOn d) [xs] ds
