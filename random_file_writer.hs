import System.Random
import System.IO
import Control.Monad
import Data.Char
import Data.List

-- Function to generate a random string of given length
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- newStdGen
    let randomChars = take len $ randomRs ('a','z') gen
    return randomChars

-- Generate a random filename using only random characters
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Generate a random string for the filename
    randomPart <- generateRandomString 10
    
    return $ "user_input_" ++ randomPart ++ ".txt"

main :: IO ()
main = do
    putStrLn "Digite sua entrada (pressione Enter para finalizar):"
    userInput <- getLine
    
    -- Generate a random filename
    randomFileName <- generateRandomFileName
    
    -- Write the input to the file
    writeFile randomFileName userInput
    
    putStrLn $ "Entrada salva no arquivo: " ++ randomFileName