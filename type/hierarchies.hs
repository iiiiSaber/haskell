-- In Haskell, deriving automatically generates implementations of typeclass instances for your custom data type.
data Pair a = MakePair a a
  deriving Show

-- so if a type is in a Show typeclass it can be printed.
class Show' a where
    show :: a -> String

instance Eq a => Eq (Pair a) where
  (MakePair x y) == (MakePair a b)   =   x==a && y==b
