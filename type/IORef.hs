-- The Haskell type IORef a from the module Data.
-- IORef is a mutable reference to a value of type a


-- newIORef :: a -> IO (IORef a)                -- create a new IORef containing a value
-- readIORef :: IORef a -> IO a                 -- produce value contained in IORef
-- writeIORef :: IORef a -> a -> IO ()          -- set value in IORef
-- modifyIORef :: IORef a -> (a -> a) -> IO ()  -- modify value contained in IORef with a pure function

import Data.IORef
import Control.Monad (forM_)

sumList :: [Int] -> IO Int
sumList xs = do r <- newIORef 0                       -- initialize r to 0
                forM_ xs (\x -> modifyIORef r (x+))   -- for every xs, add it to r
                readIORef r                           -- get last value of r
