module Functions exposing (..)


getNameById : Int -> String
getNameById num =
    case num of
        1 ->
            "Fernanda"

        2 ->
            "Miguel"

        3 ->
            "Juan"

        _ ->
            "Desconocido"


getGradeByName : String -> Float
getGradeByName name =
    case name of
        "Fernanda" ->
            9.4

        "Miguel" ->
            8.7

        _ ->
            0
