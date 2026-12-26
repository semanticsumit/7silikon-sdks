# SevenSilikon\VoiceCallsApi

All URIs are relative to https://api.7silikon.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**createOutboundCall()**](VoiceCallsApi.md#createOutboundCall) | **POST** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call |
| [**getCall()**](VoiceCallsApi.md#getCall) | **GET** /v1/calls/{id} | Fetch call details, transcript, sentiment &amp; recording URL |
| [**listCalls()**](VoiceCallsApi.md#listCalls) | **GET** /v1/calls | List recent workspace calls |


## `createOutboundCall()`

```php
createOutboundCall($outboundCallRequest): \SevenSilikon\Model\OutboundCallResponse
```

Trigger an autonomous +91 outbound AI voice call

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\VoiceCallsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$outboundCallRequest = new \SevenSilikon\Model\OutboundCallRequest(); // \SevenSilikon\Model\OutboundCallRequest

try {
    $result = $apiInstance->createOutboundCall($outboundCallRequest);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling VoiceCallsApi->createOutboundCall: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **outboundCallRequest** | [**\SevenSilikon\Model\OutboundCallRequest**](../Model/OutboundCallRequest.md)|  | |

### Return type

[**\SevenSilikon\Model\OutboundCallResponse**](../Model/OutboundCallResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getCall()`

```php
getCall($id): \SevenSilikon\Model\CallDetailResponse
```

Fetch call details, transcript, sentiment & recording URL

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\VoiceCallsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string

try {
    $result = $apiInstance->getCall($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling VoiceCallsApi->getCall: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |

### Return type

[**\SevenSilikon\Model\CallDetailResponse**](../Model/CallDetailResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listCalls()`

```php
listCalls($limit): \SevenSilikon\Model\CallsListResponse
```

List recent workspace calls

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\VoiceCallsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$limit = 25; // int

try {
    $result = $apiInstance->listCalls($limit);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling VoiceCallsApi->listCalls: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **int**|  | [optional] [default to 25] |

### Return type

[**\SevenSilikon\Model\CallsListResponse**](../Model/CallsListResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
