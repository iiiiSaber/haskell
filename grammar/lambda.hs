

f = \x -> x

x = map (\x -> x + 2 + 1) [1, 2, 3]

main = do
    print (f 2)
    print x