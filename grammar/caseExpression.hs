-- case <value> of <pattern> -> <expression>
                -- <pattern> -> <expression>


-- Original Verison
describe :: Integer -> String
describe 0 = "zero"
describe 1 = "one"
describe 2 = "an even prime"
describe n = "the number " ++ show n

-- Use case expression
-- `show` turn into string
describe' n = case n of 0 -> "zero"
                        1 -> "one"
                        2 -> "an even prime"
                        n -> "the number "++ show n


main = do
    print(describe 199)
    print(describe' 199)
