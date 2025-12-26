module Main where
import EvalExpr
import System.IO
import System.Environment
import System.Exit

main = do
    args <- getArgs
    if (checkargs args == 84)
        then printUsage >> exitWith (ExitFailure 84)
        else if (checkargs args == 1) then printUsage
        else check_data args


check_data :: [String] -> IO ()
check_data args = do
    let expr = head args
    evalexpr expr


printUsage = do
    putStrLn "USAGE: ./funEvalExpr expr\n"
    putStrLn "\texpr\t\t"

checkargs :: [String] -> Int
checkargs args = if length args == 1 && args!!0 == "-h" then 1
    else if length args /= 1 then 84
    else 0

exitWithErrorMessage :: String -> ExitCode -> IO a
exitWithErrorMessage str e = hPutStrLn stderr str >> exitWith e

exitResourceMissing :: IO a
exitResourceMissing = exitWithErrorMessage "No Argument" (ExitFailure 84)
