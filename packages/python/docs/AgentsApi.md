# sevensilikon.AgentsApi

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create_public_web_rtc_session**](AgentsApi.md#create_public_web_rtc_session) | **POST** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
[**create_web_rtc_session**](AgentsApi.md#create_web_rtc_session) | **POST** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed)
[**list_agents**](AgentsApi.md#list_agents) | **GET** /v1/agents | List active AI voice agents in the authenticated workspace
[**list_web_rtc_sessions**](AgentsApi.md#list_web_rtc_sessions) | **GET** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent


# **create_public_web_rtc_session**
> WebRtcSessionResponse create_public_web_rtc_session(id, public_web_rtc_session_request=public_web_rtc_session_request)

Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)

### Example

* Api Key Authentication (EmbedKeyAuth):

```python
import sevensilikon
from sevensilikon.models.public_web_rtc_session_request import PublicWebRtcSessionRequest
from sevensilikon.models.web_rtc_session_response import WebRtcSessionResponse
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

# Configure API key authorization: EmbedKeyAuth
configuration.api_key['EmbedKeyAuth'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['EmbedKeyAuth'] = 'Bearer'

# Enter a context with an instance of the API client
with sevensilikon.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = sevensilikon.AgentsApi(api_client)
    id = 'id_example' # str | AI Agent ID
    public_web_rtc_session_request = sevensilikon.PublicWebRtcSessionRequest() # PublicWebRtcSessionRequest |  (optional)

    try:
        # Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
        api_response = api_instance.create_public_web_rtc_session(id, public_web_rtc_session_request=public_web_rtc_session_request)
        print("The response of AgentsApi->create_public_web_rtc_session:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AgentsApi->create_public_web_rtc_session: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| AI Agent ID | 
 **public_web_rtc_session_request** | [**PublicWebRtcSessionRequest**](PublicWebRtcSessionRequest.md)|  | [optional] 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[EmbedKeyAuth](../README.md#EmbedKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | Returns LiveKit token, serverUrl, roomName &amp; widget appearance config |  -  |
**401** | Missing or invalid 7s_pub_ embed key |  -  |
**403** | Origin not allowed or embed paused |  -  |
**429** | Rate limited |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **create_web_rtc_session**
> WebRtcSessionResponse create_web_rtc_session(id, web_rtc_session_request=web_rtc_session_request)

Create authenticated WebRTC voice session (Mode B — no phone number needed)

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.web_rtc_session_request import WebRtcSessionRequest
from sevensilikon.models.web_rtc_session_response import WebRtcSessionResponse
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
    api_instance = sevensilikon.AgentsApi(api_client)
    id = 'id_example' # str | AI Agent ID
    web_rtc_session_request = sevensilikon.WebRtcSessionRequest() # WebRtcSessionRequest |  (optional)

    try:
        # Create authenticated WebRTC voice session (Mode B — no phone number needed)
        api_response = api_instance.create_web_rtc_session(id, web_rtc_session_request=web_rtc_session_request)
        print("The response of AgentsApi->create_web_rtc_session:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AgentsApi->create_web_rtc_session: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**| AI Agent ID | 
 **web_rtc_session_request** | [**WebRtcSessionRequest**](WebRtcSessionRequest.md)|  | [optional] 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | Returns short-lived LiveKit token, serverUrl, roomName &amp; iceServers |  -  |
**401** | Unauthorized |  -  |
**402** | Insufficient wallet balance |  -  |
**403** | Developer module required |  -  |
**404** | Agent not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_agents**
> AgentsListResponse list_agents()

List active AI voice agents in the authenticated workspace

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.agents_list_response import AgentsListResponse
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
    api_instance = sevensilikon.AgentsApi(api_client)

    try:
        # List active AI voice agents in the authenticated workspace
        api_response = api_instance.list_agents()
        print("The response of AgentsApi->list_agents:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AgentsApi->list_agents: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**AgentsListResponse**](AgentsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | List of agents with IDs for outbound calling and WebRTC SDK |  -  |
**401** | Unauthorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_web_rtc_sessions**
> WebRtcSessionsListResponse list_web_rtc_sessions(id, limit=limit)

List WebRTC SDK session history for an agent

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.web_rtc_sessions_list_response import WebRtcSessionsListResponse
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
    api_instance = sevensilikon.AgentsApi(api_client)
    id = 'id_example' # str | 
    limit = 25 # int |  (optional) (default to 25)

    try:
        # List WebRTC SDK session history for an agent
        api_response = api_instance.list_web_rtc_sessions(id, limit=limit)
        print("The response of AgentsApi->list_web_rtc_sessions:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling AgentsApi->list_web_rtc_sessions: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **str**|  | 
 **limit** | **int**|  | [optional] [default to 25]

### Return type

[**WebRtcSessionsListResponse**](WebRtcSessionsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | List of WebRTC sessions with external userId &amp; summaries |  -  |
**401** | Unauthorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

