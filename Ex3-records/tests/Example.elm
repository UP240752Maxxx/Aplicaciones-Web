module Example exposing (..)

-- Importamos tu código

import Expect
import Helper exposing (User, onlyStudents)
import Test exposing (..)


suite : Test
suite =
    describe "Modulo Helper"
        [ describe "onlyStudents"
            [ test "debería devolver solo el nombre de los estudiantes" <|
                \_ ->
                    let
                        testUsers =
                            [ { name = "Roberto", uType = "Student" }
                            , { name = "Estefania", uType = "Biotecnology" }
                            ]
                    in
                    onlyStudents testUsers
                        |> Expect.equal [ "Roberto" ]
            ]
        ]
