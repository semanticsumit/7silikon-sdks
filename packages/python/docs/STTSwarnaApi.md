# sevensilikon.STTSwarnaApi

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_stt_stream_url**](STTSwarnaApi.md#get_stt_stream_url) | **GET** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL
[**transcribe_audio**](STTSwarnaApi.md#transcribe_audio) | **POST** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes


# **get_stt_stream_url**
> SttStreamResponse get_stt_stream_url(lang=lang, sample_rate=sample_rate, speaker_lock=speaker_lock)

Get authenticated Swarna STT WebSocket streaming URL

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.stt_stream_response import SttStreamResponse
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
    api_instance = sevensilikon.STTSwarnaApi(api_client)
    lang = 'auto' # str |  (optional) (default to 'auto')
    sample_rate = 8000 # str |  (optional) (default to 8000)
    speaker_lock = true # str |  (optional) (default to true)

    try:
        # Get authenticated Swarna STT WebSocket streaming URL
        api_response = api_instance.get_stt_stream_url(lang=lang, sample_rate=sample_rate, speaker_lock=speaker_lock)
        print("The response of STTSwarnaApi->get_stt_stream_url:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling STTSwarnaApi->get_stt_stream_url: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **lang** | **str**|  | [optional] [default to &#39;auto&#39;]
 **sample_rate** | **str**|  | [optional] [default to 8000]
 **speaker_lock** | **str**|  | [optional] [default to true]

### Return type

[**SttStreamResponse**](SttStreamResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Returns wss:// streaming URL and audio encoding settings |  -  |
**401** | Unauthorized |  -  |
**503** | STT WebSocket upstream not configured |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transcribe_audio**
> SttTranscribeResponse transcribe_audio(audio, language=language, speaker_lock=speaker_lock)

Transcribe audio file (Swarna STT) via multipart upload or raw bytes

### Example

* Bearer (JWT or 7s_live_API_Key) Authentication (BearerAuth):

```python
import sevensilikon
from sevensilikon.models.stt_transcribe_response import SttTranscribeResponse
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
    api_instance = sevensilikon.STTSwarnaApi(api_client)
    audio = None # bytearray | WAV / PCM / OGG / WebM audio (max 10 MB)
    language = 'auto' # str |  (optional) (default to 'auto')
    speaker_lock = False # bool |  (optional) (default to False)

    try:
        # Transcribe audio file (Swarna STT) via multipart upload or raw bytes
        api_response = api_instance.transcribe_audio(audio, language=language, speaker_lock=speaker_lock)
        print("The response of STTSwarnaApi->transcribe_audio:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling STTSwarnaApi->transcribe_audio: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **audio** | **bytearray**| WAV / PCM / OGG / WebM audio (max 10 MB) | 
 **language** | **str**|  | [optional] [default to &#39;auto&#39;]
 **speaker_lock** | **bool**|  | [optional] [default to False]

### Return type

[**SttTranscribeResponse**](SttTranscribeResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Transcription JSON payload |  -  |
**400** | Missing or invalid audio |  -  |
**401** | Unauthorized |  -  |
**403** | Missing \&quot;stt\&quot; scope |  -  |
**503** | STT upstream not configured |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

