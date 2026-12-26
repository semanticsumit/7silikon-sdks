# sevensilikon.TTSKuhuApi

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**list_tts_voices**](TTSKuhuApi.md#list_tts_voices) | **GET** /v1/tts/voices | List ready built-in &amp; workspace-cloned Kuhu TTS voices
[**stream_tts**](TTSKuhuApi.md#stream_tts) | **POST** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages


# **list_tts_voices**
> TtsVoicesResponse list_tts_voices()

List ready built-in & workspace-cloned Kuhu TTS voices

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.tts_voices_response import TtsVoicesResponse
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
    api_instance = sevensilikon.TTSKuhuApi(api_client)

    try:
        # List ready built-in & workspace-cloned Kuhu TTS voices
        api_response = api_instance.list_tts_voices()
        print("The response of TTSKuhuApi->list_tts_voices:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling TTSKuhuApi->list_tts_voices: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**TtsVoicesResponse**](TtsVoicesResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Available voice catalog |  -  |
**401** | Unauthorized |  -  |
**403** | Missing \&quot;tts\&quot; scope |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **stream_tts**
> bytearray stream_tts(tts_stream_request)

Synthesize streaming speech (Kuhu TTS) across 14 Indian languages

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.tts_stream_request import TtsStreamRequest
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
    api_instance = sevensilikon.TTSKuhuApi(api_client)
    tts_stream_request = sevensilikon.TtsStreamRequest() # TtsStreamRequest | 

    try:
        # Synthesize streaming speech (Kuhu TTS) across 14 Indian languages
        api_response = api_instance.stream_tts(tts_stream_request)
        print("The response of TTSKuhuApi->stream_tts:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling TTSKuhuApi->stream_tts: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tts_stream_request** | [**TtsStreamRequest**](TtsStreamRequest.md)|  | 

### Return type

**bytearray**

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: audio/wav, audio/pcm, audio/ogg, application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Audio stream bytes (WAV / PCM / Opus) |  -  |
**400** | Invalid text or format |  -  |
**401** | Unauthorized |  -  |
**403** | Missing \&quot;tts\&quot; scope |  -  |
**503** | TTS upstream not configured |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

