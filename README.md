# RESTful JSON API Requests

Build an API client faster with some baked-in defaults:

- Separate request building and sending. Facilitates building Single Page Apps by keeping common API config in one place.
- Accept empty response bodies. Send them to the decoder as `null` values.
- Handle and decode HTTP 400 responses, such as validation errors from the server.


## Request



## Handling Responses



```
type alias HttpResult a =
    Result Http.Error a
```

```
type alias ApiResult err ok =
    HttpResult (Result err ok)
```
