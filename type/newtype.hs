-- There’s a special keyword newtype that can be used instead of data when a 
-- boxed type is needed. newtype expects exactly one constructor, with 
-- exactly one field.

newtype Money = Cents Int

-- the compiler won't accept these!
-- newtype Currency = Dollars Int | Euros Int
-- newtype Money = Money Int Int


-- newtype is more efficient