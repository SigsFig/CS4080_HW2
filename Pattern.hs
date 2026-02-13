{-# LANGUAGE FlexibleInstances #-}

module Main where


class Symantics repr where
  lit :: Int -> repr
  add :: repr -> repr -> repr
  mul :: repr -> repr -> repr
  neg :: repr -> repr            

instance Symantics Int where
  lit n    = n
  add x y  = x + y
  mul x y  = x * y
  neg x    = - x

instance Symantics String where
  lit n    = show n
  add l r  = l ++ " " ++ r ++ " +"
  mul l r  = l ++ " " ++ r ++ " *"
  neg s    = s ++ " neg"

data ExprAST = L Int | Add ExprAST ExprAST | Mul ExprAST ExprAST | Neg ExprAST
  deriving Show

instance Symantics ExprAST where
  lit = L
  add = Add
  mul = Mul
  neg = Neg

example :: Symantics repr => repr
example = mul (add (lit 1) (lit 2))
              (add (lit 4) (neg (lit 3)))


main :: IO ()
main = do
  putStrLn "RPN:"
  putStrLn (example :: String)    
  putStrLn "Evaluated:"
  print   (example :: Int)         
  putStrLn "AST:"
  print   (example :: ExprAST)