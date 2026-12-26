# SIPGatewayAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getSipGatewayConfig**](SIPGatewayAPI.md#getsipgatewayconfig) | **GET** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key)
[**listSipGatewayNumbers**](SIPGatewayAPI.md#listsipgatewaynumbers) | **GET** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway


# **getSipGatewayConfig**
```swift
    open class func getSipGatewayConfig(completion: @escaping (_ data: SipGatewayConfigResponse?, _ error: Error?) -> Void)
```

Fetch 7 Silikon managed SIP gateway configuration (masked key)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK


// Fetch 7 Silikon managed SIP gateway configuration (masked key)
SIPGatewayAPI.getSipGatewayConfig() { (response, error) in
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

[**SipGatewayConfigResponse**](SipGatewayConfigResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSipGatewayNumbers**
```swift
    open class func listSipGatewayNumbers(completion: @escaping (_ data: SipGatewayNumbersResponse?, _ error: Error?) -> Void)
```

List DID phone numbers on authenticated SIP gateway

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK


// List DID phone numbers on authenticated SIP gateway
SIPGatewayAPI.listSipGatewayNumbers() { (response, error) in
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

[**SipGatewayNumbersResponse**](SipGatewayNumbersResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

