# AuthApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getMe**](AuthApi.md#getMe) | **GET** /v1/auth/me | Get authenticated profile, scopes &amp; wallet balance |
| [**login**](AuthApi.md#login) | **POST** /v1/auth/login | Login with email/password to obtain Bearer JWT tokens |
| [**refreshToken**](AuthApi.md#refreshToken) | **POST** /v1/auth/refresh | Exchange a refreshToken for a fresh Bearer accessToken |
| [**register**](AuthApi.md#register) | **POST** /v1/auth/register | Register a developer workspace &amp; issue Bearer tokens |


<a id="getMe"></a>
# **getMe**
> MeResponse getMe()

Get authenticated profile, scopes &amp; wallet balance

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AuthApi()
try {
    val result : MeResponse = apiInstance.getMe()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AuthApi#getMe")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AuthApi#getMe")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MeResponse**](MeResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="login"></a>
# **login**
> AuthTokenResponse login(loginRequest)

Login with email/password to obtain Bearer JWT tokens

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AuthApi()
val loginRequest : LoginRequest =  // LoginRequest | 
try {
    val result : AuthTokenResponse = apiInstance.login(loginRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AuthApi#login")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AuthApi#login")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **loginRequest** | [**LoginRequest**](LoginRequest.md)|  | |

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="refreshToken"></a>
# **refreshToken**
> AuthTokenResponse refreshToken(refreshTokenRequest)

Exchange a refreshToken for a fresh Bearer accessToken

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AuthApi()
val refreshTokenRequest : RefreshTokenRequest =  // RefreshTokenRequest | 
try {
    val result : AuthTokenResponse = apiInstance.refreshToken(refreshTokenRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AuthApi#refreshToken")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AuthApi#refreshToken")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **refreshTokenRequest** | [**RefreshTokenRequest**](RefreshTokenRequest.md)|  | |

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="register"></a>
# **register**
> AuthTokenResponse register(registerRequest)

Register a developer workspace &amp; issue Bearer tokens

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AuthApi()
val registerRequest : RegisterRequest =  // RegisterRequest | 
try {
    val result : AuthTokenResponse = apiInstance.register(registerRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AuthApi#register")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AuthApi#register")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **registerRequest** | [**RegisterRequest**](RegisterRequest.md)|  | |

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

