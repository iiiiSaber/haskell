-- Let's see some examples.

-- When working with many Maybe values, the code tends to become a bit messy. Let’s 
-- look at some examples. First, we combine some functions returning Maybe String. 
-- Note the nested case we need in stealSecret: It’s not fun to write.

-- Try to login with a password.
-- `Just username` on success, `Nothing` otherwise.
login :: String -> Maybe String
login "f4bulous!" = Just "unicorn73"
login "swordfish" = Just "megahacker"
login _           = Nothing

-- Get a secret associated with a user.
-- Not all users have secrets.
secret :: String -> Maybe String
secret "megahacker" = Just "I like roses"
secret _            = Nothing

-- Login and return the user's secret, if any
stealSecret :: String -> Maybe String
stealSecret password =
  case login password of
    Nothing -> Nothing
    Just user -> case secret user of
                   Nothing -> Nothing
                   Just s -> Just ("Stole secret: "++s)


main = do
    print (stealSecret "swordfish")