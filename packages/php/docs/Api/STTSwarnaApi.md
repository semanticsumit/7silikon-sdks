# SevenSilikon\STTSwarnaApi

All URIs are relative to https://api.7silikon.com, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getSttStreamUrl()**](STTSwarnaApi.md#getSttStreamUrl) | **GET** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL |
| [**transcribeAudio()**](STTSwarnaApi.md#transcribeAudio) | **POST** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes |


## `getSttStreamUrl()`

```php
getSttStreamUrl($lang, $sampleRate, $speakerLock): \SevenSilikon\Model\SttStreamResponse
```

Get authenticated Swarna STT WebSocket streaming URL

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\STTSwarnaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$lang = 'auto'; // string
$sampleRate = '8000'; // string
$speakerLock = 'true'; // string

try {
    $result = $apiInstance->getSttStreamUrl($lang, $sampleRate, $speakerLock);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling STTSwarnaApi->getSttStreamUrl: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **lang** | **string**|  | [optional] [default to &#39;auto&#39;] |
| **sampleRate** | **string**|  | [optional] [default to &#39;8000&#39;] |
| **speakerLock** | **string**|  | [optional] [default to &#39;true&#39;] |

### Return type

[**\SevenSilikon\Model\SttStreamResponse**](../Model/SttStreamResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `transcribeAudio()`

```php
transcribeAudio($audio, $language, $speakerLock): \SevenSilikon\Model\SttTranscribeResponse
```

Transcribe audio file (Swarna STT) via multipart upload or raw bytes

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\STTSwarnaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$audio = '/path/to/file.txt'; // \SplFileObject | WAV / PCM / OGG / WebM audio (max 10 MB)
$language = 'auto'; // string
$speakerLock = false; // bool

try {
    $result = $apiInstance->transcribeAudio($audio, $language, $speakerLock);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling STTSwarnaApi->transcribeAudio: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **audio** | **\SplFileObject****\SplFileObject**| WAV / PCM / OGG / WebM audio (max 10 MB) | |
| **language** | **string**|  | [optional] [default to &#39;auto&#39;] |
| **speakerLock** | **bool**|  | [optional] [default to false] |

### Return type

[**\SevenSilikon\Model\SttTranscribeResponse**](../Model/SttTranscribeResponse.md)

### Authorization

[BearerAuth](../../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: `multipart/form-data`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
