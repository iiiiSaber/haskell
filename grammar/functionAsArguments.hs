
-- This is a function with one Int argument and return Int
addThree :: Int -> Int
addThree x = x + 3


-- THis is another function which argument is a function of Int -> Int and return Int
applyTo1 :: (Int -> Int) -> Int
applyTo1 f = f 1
-- NOTE: The type Int -> Int -> Int would be the type of a function taking two Int arguments.

main = do
    print(applyTo1 addThree)
