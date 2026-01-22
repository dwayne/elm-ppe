module Main exposing (main)

import Hello
import Html as H


main : H.Html msg
main =
    H.text <| Hello.greeting Nothing
