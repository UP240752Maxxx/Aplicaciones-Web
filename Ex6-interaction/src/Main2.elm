module Main2 exposing (..)

import Browser
import Html
import Html.Attributes
import Html.Events
import Main exposing (Interaction)


main : Program () Model Interaction
main =
    Browser.sandbox
        { init = init
        , update = update
        , view = view
        }

type alias Model =
  { current Num : Int}

init : Model
init =
  {currentNum = 10}

type Interaction
  = Increment
  | Decrement
  | Increment20




