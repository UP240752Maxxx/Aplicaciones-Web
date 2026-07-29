module Main exposing (..)

import Browser
import Html
import Html.Attributes
import Html.Events


main : Program () Model Interaction
main =
    Browser.sandbox
        { init = init
        , update = update
        , view = view
        }


type alias Model =
    { currentNum : Int }


init : Model
init =
    { currentNum = 0 }


type Interaction
    = Increment
    | Decrement


update : Interaction -> Model -> Model
update interaction model =
    case interaction of
        Increment ->
            { model | currentNum = model.currentNum + 1 }

        Decrement ->
            { model | currentNum = model.currentNum - 1 }


view : Model -> Html.Html Interaction
view model =
    Html.div [ Html.Attributes.style "display" "flex" ]
        [ Html.button [ Html.Events.onClick Decrement ] [ Html.text "-" ]
        , Html.p [] [ Html.text (String.fromInt model.currentNum) ]
        , Html.button [ Html.Events.onClick Increment ] [ Html.text "+" ]
        ]

type alias Model = { currentImg : String}
init : Model
init = { currentImg = ( case images of 
    x :: xs -> x [] ->)}

images : List String 
imagess = ["GatoG1", "GatoG2", "GatoG3"]

type alias Images = {
    first : String,
    others : List String
}

images : Images
images = { first : "GatoG1",
    others : [ "GaroG2", "GatoG3" ]
}

