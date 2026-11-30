-- Haskell has a system called algebraic datatypes for defining new types


-- data Bool = True | False
-- data Ordering = LT | EQ | GT

-- definition of a type with three values
-- like enumerations
data Color = Red | Green | Blue

-- a function that uses pattern matching on our new type
rgb :: Color -> [Double]
rgb Red = [1,0,0]
rgb Green = [0,1,0]
rgb Blue = [0,0,1]


-- Another example with fields.
-- This means a Shape can be a Circle, Rectangle, or Point.
data Shape = Circle Float | Rectangle Float Float | Point

-- Constructors
-- The things on the right hand side of a data declaration are called constructors
-- e.g., Club, and Heart and so on. And the type is Club :: Int -> Card
data Card = Joker | Heart Int | Club Int | Spade Int | Diamond Int

-- Algebraic?

-- So why are these datatypes called algebraic? This is because, theoretically speaking, 
-- each datatype can be a sum of constructors, and each constructor is a product of 
-- fields. It makes sense to think of these as sums and products for many reasons, 
-- one being that we can count the possible values of each type this way:

data Bool' = True | False            -- corresponds to 1+1. Has 2 possible values.
data TwoBools = TwoBools Bool Bool  -- corresponds to Bool*Bool, i.e. 2*2. Has 4 possible values.

-- corresponds to Bool*Bool+Bool+1 = 2*2+2+1 = 7. Has 7 possible values.
data Complex = Two Bool Bool | One Bool | None 


-- You can also define datatypes using record syntax:
-- data TypeName = Constructor { field1 :: Field1Type, field2 :: Field2Type }
data Saber = Constructor { name :: String, age :: Int }
-- non-record syntax
data Saber' = Constructor' String Int

person = Constructor "Saber" 20

main = do
    print(rgb Red)

