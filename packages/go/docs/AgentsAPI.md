# \AgentsAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**CreatePublicWebRtcSession**](AgentsAPI.md#CreatePublicWebRtcSession) | **Post** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
[**CreateWebRtcSession**](AgentsAPI.md#CreateWebRtcSession) | **Post** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed)
[**ListAgents**](AgentsAPI.md#ListAgents) | **Get** /v1/agents | List active AI voice agents in the authenticated workspace
[**ListWebRtcSessions**](AgentsAPI.md#ListWebRtcSessions) | **Get** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent



## CreatePublicWebRtcSession

> WebRtcSessionResponse CreatePublicWebRtcSession(ctx, id).PublicWebRtcSessionRequest(publicWebRtcSessionRequest).Execute()

Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)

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
	id := "id_example" // string | AI Agent ID
	publicWebRtcSessionRequest := *openapiclient.NewPublicWebRtcSessionRequest() // PublicWebRtcSessionRequest |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.AgentsAPI.CreatePublicWebRtcSession(context.Background(), id).PublicWebRtcSessionRequest(publicWebRtcSessionRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.CreatePublicWebRtcSession``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CreatePublicWebRtcSession`: WebRtcSessionResponse
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.CreatePublicWebRtcSession`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | AI Agent ID | 

### Other Parameters

Other parameters are passed through a pointer to a apiCreatePublicWebRtcSessionRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **publicWebRtcSessionRequest** | [**PublicWebRtcSessionRequest**](PublicWebRtcSessionRequest.md) |  | 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[EmbedKeyAuth](../README.md#EmbedKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CreateWebRtcSession

> WebRtcSessionResponse CreateWebRtcSession(ctx, id).WebRtcSessionRequest(webRtcSessionRequest).Execute()

Create authenticated WebRTC voice session (Mode B — no phone number needed)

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
	id := "id_example" // string | AI Agent ID
	webRtcSessionRequest := *openapiclient.NewWebRtcSessionRequest() // WebRtcSessionRequest |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.AgentsAPI.CreateWebRtcSession(context.Background(), id).WebRtcSessionRequest(webRtcSessionRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.CreateWebRtcSession``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CreateWebRtcSession`: WebRtcSessionResponse
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.CreateWebRtcSession`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | AI Agent ID | 

### Other Parameters

Other parameters are passed through a pointer to a apiCreateWebRtcSessionRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **webRtcSessionRequest** | [**WebRtcSessionRequest**](WebRtcSessionRequest.md) |  | 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListAgents

> AgentsListResponse ListAgents(ctx).Execute()

List active AI voice agents in the authenticated workspace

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
	resp, r, err := apiClient.AgentsAPI.ListAgents(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.ListAgents``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListAgents`: AgentsListResponse
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.ListAgents`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiListAgentsRequest struct via the builder pattern


### Return type

[**AgentsListResponse**](AgentsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListWebRtcSessions

> WebRtcSessionsListResponse ListWebRtcSessions(ctx, id).Limit(limit).Execute()

List WebRTC SDK session history for an agent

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
	limit := int32(56) // int32 |  (optional) (default to 25)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.AgentsAPI.ListWebRtcSessions(context.Background(), id).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.ListWebRtcSessions``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListWebRtcSessions`: WebRtcSessionsListResponse
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.ListWebRtcSessions`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiListWebRtcSessionsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **limit** | **int32** |  | [default to 25]

### Return type

[**WebRtcSessionsListResponse**](WebRtcSessionsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

