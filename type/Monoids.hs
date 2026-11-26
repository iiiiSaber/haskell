-- Associative Operations

-- (1 +  3) + (5 + 7)
--  1 + (3  + (5 + 7))
--  1  + 3  +  5 + 7


-- min 2 (min 1 3) ==> 1
-- min (min 2 1) 3 ==> 1

-- max 2 (max 1 3) ==> 3
-- max (max 2 1) 3 ==> 3


-- Semigroups
-- A semigroup is an algebraic structure (S, *), where
    -- S is a non-empty set
    -- * is a binary operation * :: S X S -> S
    -- * is associative

-- Monoid is a semigroup with an identity element e such that e * a = a for all a \in S.

-- Haskell has a type class Semigroup (defined in the module Data.Semigroup) 
-- that can be used when a type has one clear associative operation.

-- class Semigroup a where
  -- An associative operation.
--   (<>) :: a -> a -> a

data Sum a = Sum a

instance Num a => Semigroup (Sum a) where
  Sum a <> Sum b  =  Sum (a+b)


-- class Semigroup a => Monoid a where
--   -- The neutral element
--   mempty :: a

instance Num a => Monoid (Sum a) where
  mempty = Sum 0