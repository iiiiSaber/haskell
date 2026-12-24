repeatString times str = repeatHelper times str ""


-- `++` is used to concatenate string
repeatHelper n s result = if (n == 0)
                          then result
                          else repeatHelper (n - 1) s (result ++ s)

-- This can be made using pattern matching


repeatString' times str = repeatHelper' times str ""

repeatHelper' 0 _   result = result
repeatHelper' n str result = repeatHelper' (n-1) str (result++str)

-- guard: Haskell's clean, readable way of writing if / else
--   if / else branches.
describeTemp :: Int -> String
describeTemp t
      | t < 0     = "Freezing"
      | t < 20    = "Cool"
      | t < 30    = "Warm"
      | otherwise = "Hot"



main = do
    print (repeatString 3 "saber")
    print (repeatString' 3 "saber")

    print (describeTemp 10)