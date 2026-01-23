module Main exposing (main)

import Html as H
import TPPExample


main : H.Html msg
main =
    H.text <| "The answer is: " ++ String.fromInt TPPExample.example1
