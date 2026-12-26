# \TTSKuhuAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ListTtsVoices**](TTSKuhuAPI.md#ListTtsVoices) | **Get** /v1/tts/voices | List ready built-in &amp; workspace-cloned Kuhu TTS voices
[**StreamTts**](TTSKuhuAPI.md#StreamTts) | **Post** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages



## ListTtsVoices

> TtsVoicesResponse ListTtsVoices(ctx).Execute()

List ready built-in & workspace-cloned Kuhu TTS voices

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

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.TTSKuhuAPI.ListTtsVoices(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `TTSKuhuAPI.ListTtsVoices``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListTtsVoices`: TtsVoicesResponse
	fmt.Fprintf(os.Stdout, "Response from `TTSKuhuAPI.ListTtsVoices`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiListTtsVoicesRequest struct via the builder pattern


### Return type

[**TtsVoicesResponse**](TtsVoicesResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## StreamTts

> *os.File StreamTts(ctx).TtsStreamRequest(ttsStreamRequest).Execute()

Synthesize streaming speech (Kuhu TTS) across 14 Indian languages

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
	ttsStreamRequest := *openapiclient.NewTtsStreamRequest("नमस्ते! आपका ऑर्डर आज शाम 5 बजे तक डिलीवर हो जाएगा।") // TtsStreamRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.TTSKuhuAPI.StreamTts(context.Background()).TtsStreamRequest(ttsStreamRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `TTSKuhuAPI.StreamTts``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `StreamTts`: *os.File
	fmt.Fprintf(os.Stdout, "Response from `TTSKuhuAPI.StreamTts`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiStreamTtsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ttsStreamRequest** | [**TtsStreamRequest**](TtsStreamRequest.md) |  | 

### Return type

[***os.File**](*os.File.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: audio/wav, audio/pcm, audio/ogg, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

