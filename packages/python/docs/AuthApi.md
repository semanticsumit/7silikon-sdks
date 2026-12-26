# sevensilikon.AuthApi

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_me**](AuthApi.md#get_me) | **GET** /v1/auth/me | Get authenticated profile, scopes &amp; wallet balance
[**login**](AuthApi.md#login) | **POST** /v1/auth/login | Login with email/password to obtain Bearer JWT tokens
[**refresh_token**](AuthApi.md#refresh_token) | **POST** /v1/auth/refresh | Exchange a refreshToken for a fresh Bearer accessToken
[**register**](AuthApi.md#register) | **POST** /v1/auth/register | Register a developer workspace &amp; issue Bearer tokens


# **get_me**
> MeResponse get_me()

Get authenticated profile, scopes & wallet balance

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.me_response import MeResponse
from sevensilikon.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.7silikon.com
# See configuration.py for a list of all supported configuration parameters.
configuration = sevensilikon.Configuration(
    host = "https://api.7silikon.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization (JWT or 7s_live_API_Key): BearerAuth
configuration = sevensilikon.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with sevensilikon.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = sevensilikon.AuthApi(api_client)

    try:
        # Get authenticated profile, scopes & wallet balance
        api_response = api_instance.get_me()
        print("The response of AuthApi->get_me:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AuthApi->get_me: %s\n" % e)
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

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Authenticated account summary |  -  |
**401** | Missing or invalid Bearer token |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **login**
> AuthTokenResponse login(login_request)

Login with email/password to obtain Bearer JWT tokens

### Example


```python
import sevensilikon
from sevensilikon.models.auth_token_response import AuthTokenResponse
from sevensilikon.models.login_request import LoginRequest
from sevensilikon.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.7silikon.com
# See configuration.py for a list of all supported configuration parameters.
configuration = sevensilikon.Configuration(
    host = "https://api.7silikon.com"
)


# Enter a context with an instance of the API client
with sevensilikon.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = sevensilikon.AuthApi(api_client)
    login_request = sevensilikon.LoginRequest() # LoginRequest | 

    try:
        # Login with email/password to obtain Bearer JWT tokens
        api_response = api_instance.login(login_request)
        print("The response of AuthApi->login:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AuthApi->login: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **login_request** | [**LoginRequest**](LoginRequest.md)|  | 

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Authenticated — returns accessToken &amp; refreshToken |  -  |
**401** | Invalid email or password |  -  |
**403** | Account inactive or blocked |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **refresh_token**
> AuthTokenResponse refresh_token(refresh_token_request)

Exchange a refreshToken for a fresh Bearer accessToken

### Example


```python
import sevensilikon
from sevensilikon.models.auth_token_response import AuthTokenResponse
from sevensilikon.models.refresh_token_request import RefreshTokenRequest
from sevensilikon.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.7silikon.com
# See configuration.py for a list of all supported configuration parameters.
configuration = sevensilikon.Configuration(
    host = "https://api.7silikon.com"
)


# Enter a context with an instance of the API client
with sevensilikon.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = sevensilikon.AuthApi(api_client)
    refresh_token_request = sevensilikon.RefreshTokenRequest() # RefreshTokenRequest | 

    try:
        # Exchange a refreshToken for a fresh Bearer accessToken
        api_response = api_instance.refresh_token(refresh_token_request)
        print("The response of AuthApi->refresh_token:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AuthApi->refresh_token: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refresh_token_request** | [**RefreshTokenRequest**](RefreshTokenRequest.md)|  | 

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Fresh tokens issued |  -  |
**401** | Invalid or expired refresh token |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **register**
> AuthTokenResponse register(register_request)

Register a developer workspace & issue Bearer tokens

### Example


```python
import sevensilikon
from sevensilikon.models.auth_token_response import AuthTokenResponse
from sevensilikon.models.register_request import RegisterRequest
from sevensilikon.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.7silikon.com
# See configuration.py for a list of all supported configuration parameters.
configuration = sevensilikon.Configuration(
    host = "https://api.7silikon.com"
)


# Enter a context with an instance of the API client
with sevensilikon.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = sevensilikon.AuthApi(api_client)
    register_request = sevensilikon.RegisterRequest() # RegisterRequest | 

    try:
        # Register a developer workspace & issue Bearer tokens
        api_response = api_instance.register(register_request)
        print("The response of AuthApi->register:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AuthApi->register: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **register_request** | [**RegisterRequest**](RegisterRequest.md)|  | 

### Return type

[**AuthTokenResponse**](AuthTokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | Account created and Bearer tokens issued |  -  |
**400** | Invalid input or weak password |  -  |
**409** | Email already registered |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

