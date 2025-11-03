import System.IO
import System.CPUTime
import Data.Time
import Data.Time.Clock.POSIX

-- Generate a "random" filename using current time
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Get the current POSIX time (seconds since epoch) and CPU time to create a more unique identifier
    posixTime <- getPOSIXTime
    cpuTime <- getCPUTime
    let combined = floor (posixTime * 1000000) + fromInteger (cpuTime `mod` 1000000)
    return $ "output_" ++ show combined ++ ".txt"

-- Main function
main :: IO ()
main = do
    putStrLn "Digite seu texto (digite e pressione Ctrl+D para finalizar):"
    
    -- Read user input until EOF (Ctrl+D on Unix, Ctrl+Z on Windows)
    userInput <- getContents
    
    -- Generate a "random" filename
    randomFileName <- generateRandomFileName
    
    -- Write the input to the file
    writeFile randomFileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ randomFileName