# AuthAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getMe**](AuthAPI.md#getme) | **GET** /v1/auth/me | Get authenticated profile, scopes &amp; wallet balance
[**login**](AuthAPI.md#login) | **POST** /v1/auth/login | Login with email/password to obtain Bearer JWT tokens
[**refreshToken**](AuthAPI.md#refreshtoken) | **POST** /v1/auth/refresh | Exchange a refreshToken for a fresh Bearer accessToken
[**register**](AuthAPI.md#register) | **POST** /v1/auth/register | Register a developer workspace &amp; issue Bearer tokens


# **getMe**
```swift
    open class func getMe(completion: @escaping (_ data: MeResponse?, _ error: Error?) -> Void)
```

Get authenticated profile, scopes & wallet balance

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK


// Get authenticated profile, scopes & wallet balance
AuthAPI.getMe() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MeResponse**](MeResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **login**
```swift
    open class func login(loginRequest: LoginRequest, completion: @escaping (_ data: AuthTokenResponse?, _ error: Error?) -> Void)
```

Login with email/password to obtain Bearer JWT tokens

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let loginRequest = LoginRequest(email: "email_example", password: "password_example") // LoginRequest | 

// Login with email/password to obtain Bearer JWT tokens
AuthAPI.login(loginRequest: loginRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginRequest** | [**LoginRequest**](LoginRequest.md) |  | 

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **refreshToken**
```swift
    open class func refreshToken(refreshTokenRequest: RefreshTokenRequest, completion: @escaping (_ data: AuthTokenResponse?, _ error: Error?) -> Void)
```

Exchange a refreshToken for a fresh Bearer accessToken

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let refreshTokenRequest = RefreshTokenRequest(refreshToken: "refreshToken_example") // RefreshTokenRequest | 

// Exchange a refreshToken for a fresh Bearer accessToken
AuthAPI.refreshToken(refreshTokenRequest: refreshTokenRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refreshTokenRequest** | [**RefreshTokenRequest**](RefreshTokenRequest.md) |  | 

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **register**
```swift
    open class func register(registerRequest: RegisterRequest, completion: @escaping (_ data: AuthTokenResponse?, _ error: Error?) -> Void)
```

Register a developer workspace & issue Bearer tokens

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let registerRequest = RegisterRequest(name: "name_example", email: "email_example", password: "password_example", companyName: "companyName_example") // RegisterRequest | 

// Register a developer workspace & issue Bearer tokens
AuthAPI.register(registerRequest: registerRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **registerRequest** | [**RegisterRequest**](RegisterRequest.md) |  | 

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

