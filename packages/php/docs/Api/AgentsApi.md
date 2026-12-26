# SevenSilikon\AgentsApi

All URIs are relative to https://api.7silikon.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**createPublicWebRtcSession()**](AgentsApi.md#createPublicWebRtcSession) | **POST** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key) |
| [**createWebRtcSession()**](AgentsApi.md#createWebRtcSession) | **POST** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed) |
| [**listAgents()**](AgentsApi.md#listAgents) | **GET** /v1/agents | List active AI voice agents in the authenticated workspace |
| [**listWebRtcSessions()**](AgentsApi.md#listWebRtcSessions) | **GET** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent |


## `createPublicWebRtcSession()`

```php
createPublicWebRtcSession($id, $publicWebRtcSessionRequest): \SevenSilikon\Model\WebRtcSessionResponse
```

Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: EmbedKeyAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKey('x-embed-key', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = SevenSilikon\Configuration::getDefaultConfiguration()->setApiKeyPrefix('x-embed-key', 'Bearer');


$apiInstance = new SevenSilikon\Api\AgentsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | AI Agent ID
$publicWebRtcSessionRequest = new \SevenSilikon\Model\PublicWebRtcSessionRequest(); // \SevenSilikon\Model\PublicWebRtcSessionRequest

try {
    $result = $apiInstance->createPublicWebRtcSession($id, $publicWebRtcSessionRequest);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AgentsApi->createPublicWebRtcSession: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| AI Agent ID | |
| **publicWebRtcSessionRequest** | [**\SevenSilikon\Model\PublicWebRtcSessionRequest**](../Model/PublicWebRtcSessionRequest.md)|  | [optional] |

### Return type

[**\SevenSilikon\Model\WebRtcSessionResponse**](../Model/WebRtcSessionResponse.md)

### Authorization

[EmbedKeyAuth](../../README.md#EmbedKeyAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `createWebRtcSession()`

```php
createWebRtcSession($id, $webRtcSessionRequest): \SevenSilikon\Model\WebRtcSessionResponse
```

Create authenticated WebRTC voice session (Mode B — no phone number needed)

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\AgentsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | AI Agent ID
$webRtcSessionRequest = new \SevenSilikon\Model\WebRtcSessionRequest(); // \SevenSilikon\Model\WebRtcSessionRequest

try {
    $result = $apiInstance->createWebRtcSession($id, $webRtcSessionRequest);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AgentsApi->createWebRtcSession: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| AI Agent ID | |
| **webRtcSessionRequest** | [**\SevenSilikon\Model\WebRtcSessionRequest**](../Model/WebRtcSessionRequest.md)|  | [optional] |

### Return type

[**\SevenSilikon\Model\WebRtcSessionResponse**](../Model/WebRtcSessionResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listAgents()`

```php
listAgents(): \SevenSilikon\Model\AgentsListResponse
```

List active AI voice agents in the authenticated workspace

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\AgentsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->listAgents();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AgentsApi->listAgents: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\SevenSilikon\Model\AgentsListResponse**](../Model/AgentsListResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listWebRtcSessions()`

```php
listWebRtcSessions($id, $limit): \SevenSilikon\Model\WebRtcSessionsListResponse
```

List WebRTC SDK session history for an agent

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\AgentsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$limit = 25; // int

try {
    $result = $apiInstance->listWebRtcSessions($id, $limit);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AgentsApi->listWebRtcSessions: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **limit** | **int**|  | [optional] [default to 25] |

### Return type

[**\SevenSilikon\Model\WebRtcSessionsListResponse**](../Model/WebRtcSessionsListResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
