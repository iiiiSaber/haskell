
-- Type	        Values
-- Maybe Bool	Nothing, Just False, Just True
-- Maybe Int	Nothing, Just 0, Just 1, …

-- `Maybe` is like `Option` in Rust. Although it is that rust borrow from haskell.
x :: Maybe String
x = Just "saber"

y :: Maybe a
y = Nothing


-- example 2
perhapsMultiply i Nothing = i
perhapsMultiply i (Just j) = i*j   -- Note how j denotes the value inside the Just


-- example 3
-- This is a common usage which use maybe to 
-- explicitly say this variable may be Nothing which is used largely by Rust.
intOrZero :: Maybe Int -> Int
intOrZero Nothing = 0
intOrZero (Just i) = i

safeHead :: [a] -> Maybe a
safeHead xs = if null xs then Nothing else Just (head xs)

headOrZero :: [Int] -> Int
headOrZero xs = intOrZero (safeHead xs)


main = do
    print x

    print(perhapsMultiply 3 (Just 2))

