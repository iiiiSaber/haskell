
-- For the map we can define it as this
-- map :: (a -> b) -> [a] -> [b]
-- map _ []     = []
-- map g (x:xs) = g x : map g xs

-- and we can make some similar one 

mapMaybe :: (a -> b) -> Maybe a -> Maybe b
mapMaybe f Nothing = Nothing
mapMaybe f (Just x) = Just (f x)
-- NOTE: This can be seen that we transform a function f::a -> b  into an 
-- anther function map \cdot f:: Maybe a -> Maybe b


-- One more example: consider binary trees.
data Tree a = Leaf | Node a (Tree a) (Tree a)

mapTree :: (a -> b) -> Tree a -> Tree b
mapTree f Leaf = Leaf
mapTree f (Node val left right) = Node (f val) (mapTree f left) (mapTree f right)

-- Now we have three different structure-preserving mapping functions. 
-- Three similar operations over different types. Could we write a type 
-- class to capture this similarity?

-- You can write classes for type constructors in addition to types. 
-- What does this mean? Let’s just have a look at the standard type class 
-- Functor that does what we tried to do.

-- class Functor f where
--   fmap :: (a -> b) -> f a -> f b

-- Note: the f is a type constructor

-- instance Functor Maybe where
  -- In this instance, the type of fmap is:
  -- fmap :: (a -> b) -> Maybe a -> Maybe b
--   fmap f Nothing = Nothing
--   fmap f (Just x) = Just (f x)

-- Usage

-- Suppose you have a Maybe Int (either Just 2 or Nothing) and want to add 3 to it.

-- The tedious manual way (unwrapping by hand):
addThree :: Maybe Int -> Maybe Int
addThree mx = case mx of
  Nothing -> Nothing
  Just x  -> Just (x + 3)

-- The Functor way (exact same behavior):
main = do
    -- Since Maybe is an instance of Functor, (or Maybe implements Functor in other language.)
    -- so we can call its method fmap to Maybe.
    print (fmap (+3) (Just 2)) -- just 5
    print (fmap (+3) Nothing) -- Nothing

-- So KEY IDEA:
-- When we have an instance Functor MyFun we know that we can map a type X into
-- a new type MyFun X (since MyFun is a type constructor)


-- Sidenote: the term functor comes originally from a branch of mathematics called 
-- category theory. However, to work with Haskell you don’t need to know any category 
-- theory. As you progress in learning Haskell, you might get interested in category 
-- theory, and it can be a valuable source of new ideas for programming. 
-- Category theory can feel intimidating, so it’s good to know that you can get 
-- on fine without it. For now, when you see functor, you can just think 
-- “something I can map over”, or perhaps “a container”.




-- Lawful Instances

-- fmap id      === id
-- fmap (f . g) === fmap f . fmap g