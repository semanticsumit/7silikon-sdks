# SevenSilikon\SIPGatewayApi

All URIs are relative to https://api.7silikon.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getSipGatewayConfig()**](SIPGatewayApi.md#getSipGatewayConfig) | **GET** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key) |
| [**listSipGatewayNumbers()**](SIPGatewayApi.md#listSipGatewayNumbers) | **GET** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway |


## `getSipGatewayConfig()`

```php
getSipGatewayConfig(): \SevenSilikon\Model\SipGatewayConfigResponse
```

Fetch 7 Silikon managed SIP gateway configuration (masked key)

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: SipApiKey
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKey('x-api-key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKeyPrefix('x-api-key', 'Bearer');

// Configure API key authorization: SipAccountId
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKey('x-account-id', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKeyPrefix('x-account-id', 'Bearer');


$apiInstance = new SevenSilikon\Api\SIPGatewayApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->getSipGatewayConfig();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SIPGatewayApi->getSipGatewayConfig: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\SevenSilikon\Model\SipGatewayConfigResponse**](../Model/SipGatewayConfigResponse.md)

### Authorization

[SipApiKey](../../README.md#SipApiKey), [SipAccountId](../../README.md#SipAccountId)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listSipGatewayNumbers()`

```php
listSipGatewayNumbers(): \SevenSilikon\Model\SipGatewayNumbersResponse
```

List DID phone numbers on authenticated SIP gateway

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: SipApiKey
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKey('x-api-key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKeyPrefix('x-api-key', 'Bearer');

// Configure API key authorization: SipAccountId
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKey('x-account-id', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKeyPrefix('x-account-id', 'Bearer');


$apiInstance = new SevenSilikon\Api\SIPGatewayApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->listSipGatewayNumbers();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SIPGatewayApi->listSipGatewayNumbers: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\SevenSilikon\Model\SipGatewayNumbersResponse**](../Model/SipGatewayNumbersResponse.md)

### Authorization

[SipApiKey](../../README.md#SipApiKey), [SipAccountId](../../README.md#SipAccountId)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
