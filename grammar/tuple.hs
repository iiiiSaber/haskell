-- Type	                Example value
-- (String,String)	    ("Hello","World!")
-- (Int,Bool)	        (1,True)
-- (Int,Int,Int)	    (4,0,3)

-- NOTE: tuple can contain elements with different type.


x = [1, 2, 3]
y = ["a", "b", "c"]

main = do
    -- zip is similar as `zip` of python.
    print(zip x y)