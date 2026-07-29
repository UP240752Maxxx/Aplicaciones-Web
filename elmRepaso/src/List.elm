module List exposing (..)


headAdder : a -> List a -> List a
headAdder newElement list =
  newElement :: list

headAdder 1.1 [1.2, 1.3]

{-isEmpty : List String -> Bool
imEmpty list String =-}


cBool : Int -> Bool
cBool inp =
  case inp of 
    0 -> False
    _ -> True

listA : List Int
listA = [-2, -1, 0, 1, 2]

List.map cBool listA 

fib 
