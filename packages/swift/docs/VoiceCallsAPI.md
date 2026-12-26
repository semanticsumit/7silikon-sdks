# VoiceCallsAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createOutboundCall**](VoiceCallsAPI.md#createoutboundcall) | **POST** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call
[**getCall**](VoiceCallsAPI.md#getcall) | **GET** /v1/calls/{id} | Fetch call details, transcript, sentiment &amp; recording URL
[**listCalls**](VoiceCallsAPI.md#listcalls) | **GET** /v1/calls | List recent workspace calls


# **createOutboundCall**
```swift
    open class func createOutboundCall(outboundCallRequest: OutboundCallRequest, completion: @escaping (_ data: OutboundCallResponse?, _ error: Error?) -> Void)
```

Trigger an autonomous +91 outbound AI voice call

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let outboundCallRequest = OutboundCallRequest(to: "to_example", fromDid: "fromDid_example", agentId: "agentId_example", customerName: "customerName_example", preferredLanguage: "preferredLanguage_example", customVars: "TODO") // OutboundCallRequest | 

// Trigger an autonomous +91 outbound AI voice call
VoiceCallsAPI.createOutboundCall(outboundCallRequest: outboundCallRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCall**
```swift
    open class func getCall(id: String, completion: @escaping (_ data: CallDetailResponse?, _ error: Error?) -> Void)
```

Fetch call details, transcript, sentiment & recording URL

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let id = "id_example" // String | 

// Fetch call details, transcript, sentiment & recording URL
VoiceCallsAPI.getCall(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** |  | 

### Return type

[**CallDetailResponse**](CallDetailResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listCalls**
```swift
    open class func listCalls(limit: Int? = nil, completion: @escaping (_ data: CallsListResponse?, _ error: Error?) -> Void)
```

List recent workspace calls

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let limit = 987 // Int |  (optional) (default to 25)

// List recent workspace calls
VoiceCallsAPI.listCalls(limit: limit) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **Int** |  | [optional] [default to 25]

### Return type

[**CallsListResponse**](CallsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

