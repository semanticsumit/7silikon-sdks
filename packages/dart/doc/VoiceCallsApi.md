# sevensilikon_sdk.api.VoiceCallsApi

## Load the API package
```dart
import 'package:sevensilikon_sdk/api.dart';
```

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createOutboundCall**](VoiceCallsApi.md#createoutboundcall) | **POST** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call
[**getCall**](VoiceCallsApi.md#getcall) | **GET** /v1/calls/{id} | Fetch call details, transcript, sentiment & recording URL
[**listCalls**](VoiceCallsApi.md#listcalls) | **GET** /v1/calls | List recent workspace calls


# **createOutboundCall**
> OutboundCallResponse createOutboundCall(outboundCallRequest)

Trigger an autonomous +91 outbound AI voice call

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = VoiceCallsApi();
final outboundCallRequest = OutboundCallRequest(); // OutboundCallRequest | 

try {
    final result = api_instance.createOutboundCall(outboundCallRequest);
    print(result);
} catch (e) {
    print('Exception when calling VoiceCallsApi->createOutboundCall: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **outboundCallRequest** | [**OutboundCallRequest**](OutboundCallRequest.md)|  | 

### Return type

[**OutboundCallResponse**](OutboundCallResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCall**
> CallDetailResponse getCall(id)

Fetch call details, transcript, sentiment & recording URL

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = VoiceCallsApi();
final id = id_example; // String | 

try {
    final result = api_instance.getCall(id);
    print(result);
} catch (e) {
    print('Exception when calling VoiceCallsApi->getCall: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**CallDetailResponse**](CallDetailResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listCalls**
> CallsListResponse listCalls(limit)

List recent workspace calls

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = VoiceCallsApi();
final limit = 56; // int | 

try {
    final result = api_instance.listCalls(limit);
    print(result);
} catch (e) {
    print('Exception when calling VoiceCallsApi->listCalls: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 25]

### Return type

[**CallsListResponse**](CallsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

