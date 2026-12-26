# \VoiceCallsAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**CreateOutboundCall**](VoiceCallsAPI.md#CreateOutboundCall) | **Post** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call
[**GetCall**](VoiceCallsAPI.md#GetCall) | **Get** /v1/calls/{id} | Fetch call details, transcript, sentiment &amp; recording URL
[**ListCalls**](VoiceCallsAPI.md#ListCalls) | **Get** /v1/calls | List recent workspace calls



## CreateOutboundCall

> OutboundCallResponse CreateOutboundCall(ctx).OutboundCallRequest(outboundCallRequest).Execute()

Trigger an autonomous +91 outbound AI voice call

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
	outboundCallRequest := *openapiclient.NewOutboundCallRequest("+919876543210", "agent_loan_recovery_out") // OutboundCallRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.VoiceCallsAPI.CreateOutboundCall(context.Background()).OutboundCallRequest(outboundCallRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `VoiceCallsAPI.CreateOutboundCall``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CreateOutboundCall`: OutboundCallResponse
	fmt.Fprintf(os.Stdout, "Response from `VoiceCallsAPI.CreateOutboundCall`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiCreateOutboundCallRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **outboundCallRequest** | [**OutboundCallRequest**](OutboundCallRequest.md) |  | 

### Return type

[**OutboundCallResponse**](OutboundCallResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetCall

> CallDetailResponse GetCall(ctx, id).Execute()

Fetch call details, transcript, sentiment & recording URL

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
	id := "id_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.VoiceCallsAPI.GetCall(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `VoiceCallsAPI.GetCall``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `GetCall`: CallDetailResponse
	fmt.Fprintf(os.Stdout, "Response from `VoiceCallsAPI.GetCall`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiGetCallRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**CallDetailResponse**](CallDetailResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListCalls

> CallsListResponse ListCalls(ctx).Limit(limit).Execute()

List recent workspace calls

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
	limit := int32(56) // int32 |  (optional) (default to 25)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.VoiceCallsAPI.ListCalls(context.Background()).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `VoiceCallsAPI.ListCalls``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListCalls`: CallsListResponse
	fmt.Fprintf(os.Stdout, "Response from `VoiceCallsAPI.ListCalls`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiListCallsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int32** |  | [default to 25]

### Return type

[**CallsListResponse**](CallsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

