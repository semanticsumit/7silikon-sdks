# \SIPGatewayAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**GetSipGatewayConfig**](SIPGatewayAPI.md#GetSipGatewayConfig) | **Get** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key)
[**ListSipGatewayNumbers**](SIPGatewayAPI.md#ListSipGatewayNumbers) | **Get** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway



## GetSipGatewayConfig

> SipGatewayConfigResponse GetSipGatewayConfig(ctx).Execute()

Fetch 7 Silikon managed SIP gateway configuration (masked key)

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
	resp, r, err := apiClient.SIPGatewayAPI.GetSipGatewayConfig(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `SIPGatewayAPI.GetSipGatewayConfig``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `GetSipGatewayConfig`: SipGatewayConfigResponse
	fmt.Fprintf(os.Stdout, "Response from `SIPGatewayAPI.GetSipGatewayConfig`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiGetSipGatewayConfigRequest struct via the builder pattern


### Return type

[**SipGatewayConfigResponse**](SipGatewayConfigResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListSipGatewayNumbers

> SipGatewayNumbersResponse ListSipGatewayNumbers(ctx).Execute()

List DID phone numbers on authenticated SIP gateway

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
	resp, r, err := apiClient.SIPGatewayAPI.ListSipGatewayNumbers(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `SIPGatewayAPI.ListSipGatewayNumbers``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ListSipGatewayNumbers`: SipGatewayNumbersResponse
	fmt.Fprintf(os.Stdout, "Response from `SIPGatewayAPI.ListSipGatewayNumbers`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiListSipGatewayNumbersRequest struct via the builder pattern


### Return type

[**SipGatewayNumbersResponse**](SipGatewayNumbersResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

