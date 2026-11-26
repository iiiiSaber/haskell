-- This is no weirder than having an object in Java or Python that refers to 
-- another object of the same class.

data IntList = Empty | Node Int IntList
  deriving Show


ihead :: IntList -> Int
ihead (Node i _) = i

main = do
    print(ihead (Node 3 (Node 5 (Node 4 Empty))))