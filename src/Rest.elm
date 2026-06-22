module Rest exposing (ApiConfig, ApiResult, HttpResult, Method, map, request)

import Http
import Json.Decode as D exposing (Decoder)
import Json.Encode exposing (Value)


{-| Loasd

@docs Method
@docs Request

-}


{-| Result
-}
type alias HttpResult ok =
    Result Http.Error ok


{-| e
-}
type alias ApiResult err ok =
    HttpResult (Result err ok)


{-| e
-}
type alias UrlPath =
    String


type Method
    = Get
    | Head
    | Post
    | Put
    | Patch
    | Delete


{-| e
-}
type alias Request err ok msg =
    { method : Method
    , path : String
    , query : List ( String, String )
    , headers : List ( String, String )
    , body : Maybe Value
    , err : Decoder err
    , ok : Decoder ok
    , msg : ApiResult err ok -> msg
    }


{-| e
-}
type alias ApiConfig =
    { baseUri : String
    , timeout : Maybe Float
    , withCredentials : Bool
    , tracker : Maybe String
    }


response : Decoder err -> Decoder ok -> Response String -> ApiResult err ok
response decodeErr decodeOk response =
    case response of
        Http.BadUrl_ url ->
            Err (Http.BadUrl url)

        Http.Timeout_ ->
            Err Http.Timeout

        Http.NetworkError_ ->
            Err Http.NetworkError

        Http.BadStatus_ metadata body ->
            if metadata.code == 400 then
                let
                    result =
                        if body == "" then
                            D.decodeValue E.null

                        else
                            D.decodeString decodeErr body
                in
                case result of
                    Ok value ->
                        Ok (Err value)

                    Err err ->
                        Err (BadBody (D.errorToString err))

            else
                Err (Http.BadStatus metadata.statusCode)

        Http.GoodStatus_ metadata body ->
            let
                result =
                    if body == "" then
                        D.decodeValue E.null

                    else
                        D.decodeString decodeOk body
            in
            case result of
                Ok value ->
                    Ok value

                Err err ->
                    Err (Http.BadBody (D.errorToString err))


map : (a -> b) -> Request err ok a -> Request err ok b
map f request =
    { requtest | msg = f >> msg }


request : Request err ok msg -> Cmd msg
request req =
    0


get : UrlPath -> Query -> Decoder ok -> Request Never ok ()
get path query ok =
    0
