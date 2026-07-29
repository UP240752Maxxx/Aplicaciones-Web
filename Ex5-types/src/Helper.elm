module Helper exposing (..)

type GradeStatus
       = Approved
       | Failed
       | Pending


   result : GradeStatus
   result =
       Pending


   extraExam : GradeStatus -> Bool
   extraExam resuult =
       case resuult of
           Approved ->
               False

           Failed ->
               True

           Pending ->
               False




categoricalGrade : List Float -> List GradeStatus
categoricalGrade grades =
    List.map gradeToCat grades


gradeToCat : Float -> GradeStatus
gradeToCat grade =
    if grade >= 7 then
        Approved

    else if grade < 0 then
        Pending

    else
        Failed
