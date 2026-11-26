data Pair a = MakePair a a
  deriving Show


instance Eq a => Eq (Pair a) where
  (MakePair x y) == (MakePair a b)   =   x==a && y==b
