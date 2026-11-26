-- Type	                    Values
-- Either Int Bool	        Left 0, Left 1, Right False, Right True, …
-- Either String [Int]	    Left "asdf", Right [0,1,2], …
-- Either Integer Integer	Left 0, Right 0, Left 1, Right 1, …

readInt :: String -> Either String Int
readInt "0" = Right 0
readInt "1" = Right 1
readInt s = Left ("Unsupported string: " ++ s)



-- example 2
iWantAString :: Either Int String -> String
iWantAString (Right str)   = str
iWantAString (Left number) = show number

main = do
    print(readInt "10")
    print(iWantAString (Right "saber"))
    print(iWantAString (Left 10))

