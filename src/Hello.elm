module Hello exposing (greeting)


greeting : Maybe String -> String
greeting maybeName =
    case maybeName of
        Nothing ->
            "Hello, world!"

        Just name ->
            "Hello, " ++ name ++ "!"
