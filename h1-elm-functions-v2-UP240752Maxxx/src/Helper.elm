module Helper exposing (..)


double : number -> number
double inputNum =
    2 * inputNum


square : number -> number
square inputNum =
    inputNum * inputNum


greet : String -> String
greet inputTxt =
    "Hello " ++ inputTxt ++ "!"


above5 : number -> Bool
above5 inputNum =
    inputNum > 5


ifBoolTranslate : Bool -> String
ifBoolTranslate inputBool =
    if inputBool then
        "Verdadero"

    else
        "Falso"


ifNumberSign : number -> String
ifNumberSign inputNum =
    if inputNum == 0 then
        "Neutral"

    else if inputNum < 0 then
        "Negative"

    else
        "Positive"


getNameById : Int -> String
getNameById inputId =
    case inputId of
        1 ->
            "Fernanda"

        2 ->
            "Miguel"

        3 ->
            "Juan"

        _ ->
            "Desconocido"


getGradeByName : String -> Float
getGradeByName inputGrade =
    case inputGrade of
        "Fernanda" ->
            9.4

        "Miguel" ->
            8.7

        "Juan" ->
            9.3

        _ ->
            0


isEmpty : List String -> Bool
isEmpty lista =
    case lista of
        [] ->
            True

        _ ->
            False


head : List Int -> Int
head list =
    case list of
        [] ->
            -100

        x :: xs ->
            x


isLegalAge : number -> Bool
isLegalAge age =
    if age >= 18 then
        True

    else
        False

