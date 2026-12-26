# sevensilikon.APIKeysApi

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create_api_key**](APIKeysApi.md#create_api_key) | **POST** /v1/auth/api-keys | Create a persistent revocable 7s_live_... API key (shown once)
[**list_api_keys**](APIKeysApi.md#list_api_keys) | **GET** /v1/auth/api-keys | List workspace Developer API keys (hashes &amp; secrets hidden)
[**revoke_api_key**](APIKeysApi.md#revoke_api_key) | **DELETE** /v1/auth/api-keys | Revoke a Developer API key immediately


# **create_api_key**
> CreateApiKeyResponse create_api_key(create_api_key_request)

Create a persistent revocable 7s_live_... API key (shown once)

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.create_api_key_request import CreateApiKeyRequest
from sevensilikon.models.create_api_key_response import CreateApiKeyResponse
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
    api_instance = sevensilikon.APIKeysApi(api_client)
    create_api_key_request = sevensilikon.CreateApiKeyRequest() # CreateApiKeyRequest | 

    try:
        # Create a persistent revocable 7s_live_... API key (shown once)
        api_response = api_instance.create_api_key(create_api_key_request)
        print("The response of APIKeysApi->create_api_key:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling APIKeysApi->create_api_key: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **create_api_key_request** | [**CreateApiKeyRequest**](CreateApiKeyRequest.md)|  | 

### Return type

[**CreateApiKeyResponse**](CreateApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | API key created — raw key returned ONCE |  -  |
**401** | Unauthorized |  -  |
**403** | Owner/Admin role required |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_api_keys**
> ApiKeysListResponse list_api_keys()

List workspace Developer API keys (hashes & secrets hidden)

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.api_keys_list_response import ApiKeysListResponse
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
    api_instance = sevensilikon.APIKeysApi(api_client)

    try:
        # List workspace Developer API keys (hashes & secrets hidden)
        api_response = api_instance.list_api_keys()
        print("The response of APIKeysApi->list_api_keys:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling APIKeysApi->list_api_keys: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**ApiKeysListResponse**](ApiKeysListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Array of key summaries |  -  |
**401** | Unauthorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **revoke_api_key**
> RevokeApiKeyResponse revoke_api_key(id)

Revoke a Developer API key immediately

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.revoke_api_key_response import RevokeApiKeyResponse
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
    api_instance = sevensilikon.APIKeysApi(api_client)
    id = 'id_example' # str | API key ID (`dkey_...`)

    try:
        # Revoke a Developer API key immediately
        api_response = api_instance.revoke_api_key(id)
        print("The response of APIKeysApi->revoke_api_key:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling APIKeysApi->revoke_api_key: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| API key ID (&#x60;dkey_...&#x60;) | 

### Return type

[**RevokeApiKeyResponse**](RevokeApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Key revoked |  -  |
**401** | Unauthorized |  -  |
**404** | Key not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

