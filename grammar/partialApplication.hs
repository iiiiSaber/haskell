add a b = a + b

-- Partial application, we can only give a partial argument, and it will become a new 
-- function with remain arguments.
addThree = add 3

-- example 2

result = map (add 3) [1, 2, 3]


main = do
    print(addThree 2)
    print result
