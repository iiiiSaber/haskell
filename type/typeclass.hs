
-- (==) :: (Eq a) => a -> a -> Bool

-- The type (Eq a) => a -> a -> Bool means: for all types a that belong to the class Eq, 
-- this is a function of type a -> a -> Bool. That is, if the type a is a member of 
-- the class Eq, you can give two values of type a to == and get a Bool result.

-- (+) :: (Num a) => a -> a -> a
-- Similarly, the type (Num a) => a -> a -> a means: for all types a that belong to 
-- the class Num, this is a function of type a -> a -> a. That is, you can give two 
-- values of the same type a to + and get out a third value of type a, as long as 
-- a is a member of Num.


-- This doesn’t work, this a should be a Eq class.
-- f :: (a -> a) -> a -> Bool
-- f g x = x == g x


f :: (Eq a) => (a -> a) -> a -> Bool
f g x = x == g x


-- Summary: So a type class is just a collection of some types and identify them using 
-- that type class name. 


-- Standard Type Classes
-- Eq

-- Ord
-- compare :: Ord a => a -> a -> Ordering

-- Num, Integral, Fractional, Floating



-- A typeclass is defined using class syntax. 
-- Here’s a class Size that contains one function, `size`
class Size a where
  size :: a -> Int

-- Instances of a class are defined with `instance` syntax to make type becomes a member
-- of class.

instance Size Int where
  size x = abs x

instance Size [a] where
  size xs = length xs

-- A class can contain multiple functions, and even constants.

class Size' a where
  empty :: a
  size' :: a -> Int
  sameSize :: a -> a -> Bool

instance Size' (Maybe a) where
  empty = Nothing

  size' Nothing = 0
  size' (Just a) = 1

  sameSize x y = size' x == size' y

instance Size' [a] where
  empty = []
  size' xs = length xs
  sameSize x y = size x == size y



-- Default Implementations
class Example a where
  example :: a           -- the main example for the type `a`
  examples :: [a]        -- a short list of examples
  examples = [example]   -- ...defaulting to just the main example

instance Example Int where
  example = 1
  examples = [0,1,2]



-- Final summary: So class is like the interface in java.
main = do
    print(size [True,False])
    print(example::Int)

