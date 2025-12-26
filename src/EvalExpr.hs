module EvalExpr where
import System.Exit
import Lib
import Text.Printf
import ParseExpr
import Data.List.Split

fill_operator :: [Data] -> [String] -> [Data]
fill_operator xo [] = xo
fill_operator xo xp = do
    let res = head xp
    let x2 = tail xp
    let ret = xo ++ [(False, 0, res)]
    fill_operator ret x2


find_parentesis :: [String] -> [Data] -> [String] -> [Data]
find_parentesis tokens output [] = format_stack tokens output []
find_parentesis tokens output operators = do
    let noperators = tail operators
    let op = head operators
    if op == "("
        then do
            format_stack tokens output noperators
    else do
        let nout = output ++ [(False, 0, op)]
        find_parentesis tokens nout noperators

format_stack :: [String] -> [Data] -> [String] -> [Data]
format_stack [] xo xp = do
    fill_operator xo xp
format_stack tokens output operator = do
    let token = head tokens
    let ntokens = tail tokens
    if substring token "*/+-^"
        then do
            let op = token : operator
            format_stack ntokens output op
    else if substring token "("
        then do
            let op = token : operator
            format_stack ntokens output op
    else if substring token ")"
        then do
            find_parentesis ntokens output operator
    else do
        let nout = output ++ [(True, read token :: Float, "")]
        if length operator == 0
            then do
                format_stack ntokens nout operator
        else do
            let ntok = head operator
            if substring ntok "*/^"
                then do
                    let nop = tail operator
                    let nnout = nout ++ [(False, 0, head operator)]
                    format_stack ntokens nnout nop
            else do
                format_stack ntokens nout operator

calc_stack :: [Data] -> [Float] -> [Float]
calc_stack [] output = output
calc_stack ((isnum, num, op):stack) output = do
    if isnum == True
        then do
            let res = output ++ [num]
            calc_stack stack res
        else do
            let op1 = last output
            let out = init output

            let op2 = last out
            let outt = init out

            let res = calc op1 op2 op
            let ret = outt ++ [res]

            calc_stack stack ret

calc :: Float -> Float -> String -> Float
calc num1 num2 "+" = num1 + num2
calc num1 num2 "-" = num2 - num1
calc num1 num2 "*" = num1 * num2
calc num1 num2 "/" = num2 / num1
calc num1 num2 "^" = num2 ** num1


evalexpr :: String -> IO ()
evalexpr expr = do
    let new_expr = remove " " expr
    let output = []
    let tmp_expr = split (dropInitBlank $ oneOf "+-*/^()") new_expr

    let valid_expr = filter (not . null) tmp_expr
    let stack = format_stack valid_expr [] []

    let re = calc_stack stack []
    let res = head re
    printf "%.2f\n" res
