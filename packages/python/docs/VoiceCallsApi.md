# sevensilikon.VoiceCallsApi

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create_outbound_call**](VoiceCallsApi.md#create_outbound_call) | **POST** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call
[**get_call**](VoiceCallsApi.md#get_call) | **GET** /v1/calls/{id} | Fetch call details, transcript, sentiment &amp; recording URL
[**list_calls**](VoiceCallsApi.md#list_calls) | **GET** /v1/calls | List recent workspace calls


# **create_outbound_call**
> OutboundCallResponse create_outbound_call(outbound_call_request)

Trigger an autonomous +91 outbound AI voice call

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.outbound_call_request import OutboundCallRequest
from sevensilikon.models.outbound_call_response import OutboundCallResponse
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
    api_instance = sevensilikon.VoiceCallsApi(api_client)
    outbound_call_request = sevensilikon.OutboundCallRequest() # OutboundCallRequest | 

    try:
        # Trigger an autonomous +91 outbound AI voice call
        api_response = api_instance.create_outbound_call(outbound_call_request)
        print("The response of VoiceCallsApi->create_outbound_call:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling VoiceCallsApi->create_outbound_call: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **outbound_call_request** | [**OutboundCallRequest**](OutboundCallRequest.md)|  | 

### Return type

[**OutboundCallResponse**](OutboundCallResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | Call initiated (ringing) |  -  |
**400** | Invalid phone or missing active caller DID |  -  |
**401** | Unauthorized |  -  |
**403** | Missing \&quot;calls\&quot; scope |  -  |
**404** | Agent not found |  -  |
**409** | Number is on workspace DND / suppression list |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_call**
> CallDetailResponse get_call(id)

Fetch call details, transcript, sentiment & recording URL

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.call_detail_response import CallDetailResponse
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
    api_instance = sevensilikon.VoiceCallsApi(api_client)
    id = 'id_example' # str | 

    try:
        # Fetch call details, transcript, sentiment & recording URL
        api_response = api_instance.get_call(id)
        print("The response of VoiceCallsApi->get_call:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling VoiceCallsApi->get_call: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**|  | 

### Return type

[**CallDetailResponse**](CallDetailResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Full call record |  -  |
**401** | Unauthorized |  -  |
**404** | Call not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_calls**
> CallsListResponse list_calls(limit=limit)

List recent workspace calls

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.calls_list_response import CallsListResponse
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
    api_instance = sevensilikon.VoiceCallsApi(api_client)
    limit = 25 # int |  (optional) (default to 25)

    try:
        # List recent workspace calls
        api_response = api_instance.list_calls(limit=limit)
        print("The response of VoiceCallsApi->list_calls:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling VoiceCallsApi->list_calls: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 25]

### Return type

[**CallsListResponse**](CallsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Recent calls list |  -  |
**401** | Unauthorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

