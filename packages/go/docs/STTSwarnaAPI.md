# \STTSwarnaAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**GetSttStreamUrl**](STTSwarnaAPI.md#GetSttStreamUrl) | **Get** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL
[**TranscribeAudio**](STTSwarnaAPI.md#TranscribeAudio) | **Post** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes



## GetSttStreamUrl

> SttStreamResponse GetSttStreamUrl(ctx).Lang(lang).SampleRate(sampleRate).SpeakerLock(speakerLock).Execute()

Get authenticated Swarna STT WebSocket streaming URL

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/7silikon/7silikon-go/sevensilikon"
)

func main() {
	lang := "lang_example" // string |  (optional) (default to "auto")
	sampleRate := "sampleRate_example" // string |  (optional) (default to "8000")
	speakerLock := "speakerLock_example" // string |  (optional) (default to "true")

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.STTSwarnaAPI.GetSttStreamUrl(context.Background()).Lang(lang).SampleRate(sampleRate).SpeakerLock(speakerLock).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `STTSwarnaAPI.GetSttStreamUrl``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `GetSttStreamUrl`: SttStreamResponse
	fmt.Fprintf(os.Stdout, "Response from `STTSwarnaAPI.GetSttStreamUrl`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiGetSttStreamUrlRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **lang** | **string** |  | [default to &quot;auto&quot;]
 **sampleRate** | **string** |  | [default to &quot;8000&quot;]
 **speakerLock** | **string** |  | [default to &quot;true&quot;]

### Return type

[**SttStreamResponse**](SttStreamResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## TranscribeAudio

> SttTranscribeResponse TranscribeAudio(ctx).Audio(audio).Language(language).SpeakerLock(speakerLock).Execute()

Transcribe audio file (Swarna STT) via multipart upload or raw bytes

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/7silikon/7silikon-go/sevensilikon"
)

func main() {
	audio := os.NewFile(1234, "some_file") // *os.File | WAV / PCM / OGG / WebM audio (max 10 MB)
	language := "language_example" // string |  (optional) (default to "auto")
	speakerLock := true // bool |  (optional) (default to false)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.STTSwarnaAPI.TranscribeAudio(context.Background()).Audio(audio).Language(language).SpeakerLock(speakerLock).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `STTSwarnaAPI.TranscribeAudio``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `TranscribeAudio`: SttTranscribeResponse
	fmt.Fprintf(os.Stdout, "Response from `STTSwarnaAPI.TranscribeAudio`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiTranscribeAudioRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **audio** | ***os.File** | WAV / PCM / OGG / WebM audio (max 10 MB) | 
 **language** | **string** |  | [default to &quot;auto&quot;]
 **speakerLock** | **bool** |  | [default to false]

### Return type

[**SttTranscribeResponse**](SttTranscribeResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

