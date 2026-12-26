# SevenSilikon\TTSKuhuApi

All URIs are relative to https://api.7silikon.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**listTtsVoices()**](TTSKuhuApi.md#listTtsVoices) | **GET** /v1/tts/voices | List ready built-in &amp; workspace-cloned Kuhu TTS voices |
| [**streamTts()**](TTSKuhuApi.md#streamTts) | **POST** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages |


## `listTtsVoices()`

```php
listTtsVoices(): \SevenSilikon\Model\TtsVoicesResponse
```

List ready built-in & workspace-cloned Kuhu TTS voices

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\TTSKuhuApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->listTtsVoices();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TTSKuhuApi->listTtsVoices: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\SevenSilikon\Model\TtsVoicesResponse**](../Model/TtsVoicesResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `streamTts()`

```php
streamTts($ttsStreamRequest): \SplFileObject
```

Synthesize streaming speech (Kuhu TTS) across 14 Indian languages

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\TTSKuhuApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$ttsStreamRequest = new \SevenSilikon\Model\TtsStreamRequest(); // \SevenSilikon\Model\TtsStreamRequest

try {
    $result = $apiInstance->streamTts($ttsStreamRequest);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TTSKuhuApi->streamTts: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **ttsStreamRequest** | [**\SevenSilikon\Model\TtsStreamRequest**](../Model/TtsStreamRequest.md)|  | |

### Return type

**\SplFileObject**

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `audio/wav`, `audio/pcm`, `audio/ogg`, `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
