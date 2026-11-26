import qualified Data.Map as Map
import Data.Array


-- construct Map from list of tuple.
oneMap = Map.fromList [("z",3),("w",4)]


-- Array
-- array :: Ix i => (i, i) -> [(i, e)] -> Array i e
-- the Array type is parameterized by two types: the index type and the element type. 
-- Most other programming languages only parameterize arrays with the element type, 
-- but the index type is always int.

-- Not all types can be index types. Only types that are similar to integers are 
-- suitable. That is the reason for the Ix i class constraint. The Ix class collects 
-- all the types that can be used as array indices.

-- Secondly, the array function takes an extra (i,i) parameter. 
-- These are the minimum and maximum indices of the array.

-- Create an Array with index of Int and element of String and index ranges from 7 to 11
myArray :: Array Int String
myArray = array (7,11) [(7,"seven"), (8,"eight"), (9,"nine"), (10,"ten"), (11,"ELEVEN")]






main = do
    -- Find value using key `z` in a Map `oneMap`
    print (Map.lookup "z" oneMap)

    -- use `!` to access
    print(myArray ! 8)



