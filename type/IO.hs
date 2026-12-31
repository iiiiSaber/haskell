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

-- A do-block builds a value of type IO <something>.
-- foo = do
--   ...
--   lastOp
-- The lastOp must be of type IO X (for some X).

printTwoThings :: IO ()
printTwoThings = do 
  putStrLn "Hello!"
  putStrLn "How are you?"


-- we can add the parameters
askQuestion :: String -> IO String
askQuestion question = do
    print question
    getLine


-- return in haskell
-- In other languages return is a built-in keyword, but in Haskell it’s just a function.
-- The return :: a -> IO a function takes a value and turns it into an operation, that produces the value.
produceThree :: IO Int
produceThree = return 3
-- This is used to match the design of do notation. since as the last operation/action.


-- The entry point of a Haskell program must have type IO ()
main :: IO ()
main = do
    -- putStrLn :: String -> IO ()
    putStrLn "hello"

    -- If op :: IO X and you have var <- op, var will have type X.
    name <- getLine
    print name
    printTwoThings
    ans <- askQuestion "Who am I?"
    print ans

    