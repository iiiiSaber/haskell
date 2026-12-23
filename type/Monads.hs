-- Things like reading input, writing to a file, or talking
-- over the network are side effects. Side effects can’t be
-- represented with pure functional code

-- However, representing side-effects and impurity in a pure language is possible. 
-- There are many ways of doing it, and the Haskell way is to use Monads.


-- let's first learn the IO.
-- In Haskell, IO is a type that represents an action that interacts with the
--  outside world.

-- For the type `IO a`, an action that interacts with the world and produces a String
-- You can build your own IO actions by combining other actions with do-notation
-- do notation: Lets you sequence multiple IO actions step by step, top to bottom.
printTwoThings :: IO ()
printTwoThings = do 
  putStrLn "Hello!"
  putStrLn "How are you?"


-- The entry point of a Haskell program must have type IO ()
main :: IO ()
main = do
    -- putStrLn :: String -> IO ()
    putStrLn "hello"
    name <- getLine
    print name
    printTwoThings