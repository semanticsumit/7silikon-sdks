# sevensilikon_sdk.api.AgentsApi

## Load the API package
```dart
import 'package:sevensilikon_sdk/api.dart';
```

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createPublicWebRtcSession**](AgentsApi.md#createpublicwebrtcsession) | **POST** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
[**createWebRtcSession**](AgentsApi.md#createwebrtcsession) | **POST** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed)
[**listAgents**](AgentsApi.md#listagents) | **GET** /v1/agents | List active AI voice agents in the authenticated workspace
[**listWebRtcSessions**](AgentsApi.md#listwebrtcsessions) | **GET** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent


# **createPublicWebRtcSession**
> WebRtcSessionResponse createPublicWebRtcSession(id, publicWebRtcSessionRequest)

Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure API key authorization: EmbedKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('EmbedKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('EmbedKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = AgentsApi();
final id = id_example; // String | AI Agent ID
final publicWebRtcSessionRequest = PublicWebRtcSessionRequest(); // PublicWebRtcSessionRequest | 

try {
    final result = api_instance.createPublicWebRtcSession(id, publicWebRtcSessionRequest);
    print(result);
} catch (e) {
    print('Exception when calling AgentsApi->createPublicWebRtcSession: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| AI Agent ID | 
 **publicWebRtcSessionRequest** | [**PublicWebRtcSessionRequest**](PublicWebRtcSessionRequest.md)|  | [optional] 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[EmbedKeyAuth](../README.md#EmbedKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createWebRtcSession**
> WebRtcSessionResponse createWebRtcSession(id, webRtcSessionRequest)

Create authenticated WebRTC voice session (Mode B — no phone number needed)

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AgentsApi();
final id = id_example; // String | AI Agent ID
final webRtcSessionRequest = WebRtcSessionRequest(); // WebRtcSessionRequest | 

try {
    final result = api_instance.createWebRtcSession(id, webRtcSessionRequest);
    print(result);
} catch (e) {
    print('Exception when calling AgentsApi->createWebRtcSession: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| AI Agent ID | 
 **webRtcSessionRequest** | [**WebRtcSessionRequest**](WebRtcSessionRequest.md)|  | [optional] 

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listAgents**
> AgentsListResponse listAgents()

List active AI voice agents in the authenticated workspace

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AgentsApi();

try {
    final result = api_instance.listAgents();
    print(result);
} catch (e) {
    print('Exception when calling AgentsApi->listAgents: $e\n');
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
> WebRtcSessionsListResponse listWebRtcSessions(id, limit)

List WebRTC SDK session history for an agent

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AgentsApi();
final id = id_example; // String | 
final limit = 56; // int | 

try {
    final result = api_instance.listWebRtcSessions(id, limit);
    print(result);
} catch (e) {
    print('Exception when calling AgentsApi->listWebRtcSessions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **limit** | **int**|  | [optional] [default to 25]

### Return type

[**WebRtcSessionsListResponse**](WebRtcSessionsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

