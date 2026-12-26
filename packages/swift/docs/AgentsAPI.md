# AgentsAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createPublicWebRtcSession**](AgentsAPI.md#createpublicwebrtcsession) | **POST** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
[**createWebRtcSession**](AgentsAPI.md#createwebrtcsession) | **POST** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed)
[**listAgents**](AgentsAPI.md#listagents) | **GET** /v1/agents | List active AI voice agents in the authenticated workspace
[**listWebRtcSessions**](AgentsAPI.md#listwebrtcsessions) | **GET** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent


# **createPublicWebRtcSession**
```swift
    open class func createPublicWebRtcSession(id: String, publicWebRtcSessionRequest: PublicWebRtcSessionRequest? = nil, completion: @escaping (_ data: WebRtcSessionResponse?, _ error: Error?) -> Void)
```

Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let id = "id_example" // String | AI Agent ID
let publicWebRtcSessionRequest = PublicWebRtcSessionRequest(userId: "userId_example", userName: "userName_example", language: "language_example", customVars: "TODO") // PublicWebRtcSessionRequest |  (optional)

// Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
AgentsAPI.createPublicWebRtcSession(id: id, publicWebRtcSessionRequest: publicWebRtcSessionRequest) { (response, error) in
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
 **id** | **String** | AI Agent ID | 
 **publicWebRtcSessionRequest** | [**PublicWebRtcSessionRequest**](PublicWebRtcSessionRequest.md) |  | [optional] 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[EmbedKeyAuth](../README.md#EmbedKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createWebRtcSession**
```swift
    open class func createWebRtcSession(id: String, webRtcSessionRequest: WebRtcSessionRequest? = nil, completion: @escaping (_ data: WebRtcSessionResponse?, _ error: Error?) -> Void)
```

Create authenticated WebRTC voice session (Mode B — no phone number needed)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let id = "id_example" // String | AI Agent ID
let webRtcSessionRequest = WebRtcSessionRequest(userId: "userId_example", userName: "userName_example", language: "language_example", maxSessionSeconds: 123, customVars: "TODO") // WebRtcSessionRequest |  (optional)

// Create authenticated WebRTC voice session (Mode B — no phone number needed)
AgentsAPI.createWebRtcSession(id: id, webRtcSessionRequest: webRtcSessionRequest) { (response, error) in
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
 **id** | **String** | AI Agent ID | 
 **webRtcSessionRequest** | [**WebRtcSessionRequest**](WebRtcSessionRequest.md) |  | [optional] 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAgents**
```swift
    open class func listAgents(completion: @escaping (_ data: AgentsListResponse?, _ error: Error?) -> Void)
```

List active AI voice agents in the authenticated workspace

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK


// List active AI voice agents in the authenticated workspace
AgentsAPI.listAgents() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

[**AgentsListResponse**](AgentsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listWebRtcSessions**
```swift
    open class func listWebRtcSessions(id: String, limit: Int? = nil, completion: @escaping (_ data: WebRtcSessionsListResponse?, _ error: Error?) -> Void)
```

List WebRTC SDK session history for an agent

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let id = "id_example" // String | 
let limit = 987 // Int |  (optional) (default to 25)

// List WebRTC SDK session history for an agent
AgentsAPI.listWebRtcSessions(id: id, limit: limit) { (response, error) in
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
 **limit** | **Int** |  | [optional] [default to 25]

### Return type

[**WebRtcSessionsListResponse**](WebRtcSessionsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

