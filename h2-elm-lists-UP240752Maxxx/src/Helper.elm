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


canBuyAlcohol : List number -> List Bool
canBuyAlcohol ages =
    List.map isLegalAge ages


agee : List Int
agee =
    [ 21, 13, 23, 17 ]


allUpperCase : List String -> List String
allUpperCase names =
    List.map String.toUpper names


a : List String
a =
    [ "bob esponja", "avatar aang", "korra" ]


approveCourse : List Float -> List Bool
approveCourse gradesList =
    List.map (\n -> n >= 7) gradesList


grades : List Float
grades =
    [ 9.7, 7.9, 4.7, 7 ]

langs : { name: String, releaseYear : Int, currentVersion : String}
langs =
    {name = "Java"
    , releaseYear = 1995
    ,currentVersion = "16 de septiembre de 2025" }


languageNames : List {name: String, releaseYear : Int, currentVersion : String} -> List String
languageNames List =
    List.map .name List
