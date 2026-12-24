-- module Examples.ReadTypes where is a module declaration placed at the top
--   of a Haskell file.
-- where — means "everything below this line is part of
--   this module."
module Examples.ReadTypes where

import Control.Monad (forM)
import Data.List (isInfixOf, isSuffixOf)
import System.Directory (listDirectory, doesDirectoryExist)

-- a line is a type signature if it contains :: but does not contain =
isTypeSignature :: String -> Bool
isTypeSignature s = not (isInfixOf "=" s) && isInfixOf "::" s


-- return list of types for a .hs file

readTypesFile:: FilePath -> IO [String]
readTypesFile file
    -- if it is a .hs file, using the readFile to read the content
    | isSuffixOf ".hs" file = do content <- readFile file
                                 let ls = lines content
                                 return (filter isTypeSignature ls)
    -- else
    | otherwise             = return []


-- list children of directory, prepend directory name
qualifiedChildren:: String -> IO [String]
qualifiedChildren path = do childs <- listDirectory path
                            return (map (\name -> path ++ "/" ++ name) childs)


                    
-- Both forM and mapM_ in type/readTypes.hs are loop-like
--   versions of map for IO actions. `M` means Monad.

readTypeDir::String  -> IO[String]
readTypeDir path = do childs <- qualifiedChildren path
                      typess <- forM childs readTypes
                      return (concat typess) 

-- recursively read types contained in a file or directory
-- note mutual recursion with readTypesDir
readTypes :: String -> IO [String]
readTypes path = do isDir <- doesDirectoryExist path
                    if isDir then readTypeDir path else readTypesFile path


main::IO()
main = do
    ts <- readTypes "."
    mapM_ putStrLn ts
