# OpenAPIClient-php

Official REST & streaming API for 7Silikon **Kuhu TTS**, **Swarna STT**, **+91 Autonomous AI Voice Agents**, **Developer API Keys**, and **SIP Gateway**.

**Quick Start Auth Flow:**
1. Call `POST /v1/auth/register` or `POST /v1/auth/login` to receive a short-lived `accessToken` (1h JWT) and `refreshToken` (7d).
2. Click **Authorize** above and paste the `accessToken` (or a persistent `7s_live_...` API Key from `POST /v1/auth/api-keys`).
3. Execute any TTS, STT, Agents, or Outbound Voice Call endpoint directly.

For more information, please visit [https://docs.7silikon.com/apis/](https://docs.7silikon.com/apis/).

## Installation & Usage

### Requirements

PHP 7.4 and later.
Should also work with PHP 8.0.

### Composer

To install the bindings via [Composer](https://getcomposer.org/), add the following to `composer.json`:

```json
{
  "repositories": [
    {
      "type": "vcs",
      "url": "https://github.com/7silikon/7silikon-php.git"
    }
  ],
  "require": {
    "7silikon/7silikon-php": "*@dev"
  }
}
```

Then run `composer install`

### Manual Installation

Download the files and include `autoload.php`:

```php
<?php
require_once('/path/to/OpenAPIClient-php/vendor/autoload.php');
```

## Getting Started

Please follow the [installation procedure](#installation--usage) and then run the following:

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');



// Configure Bearer (JWT or 7s_live_API_Key) authorization: BearerAuth
$config = SevenSilikon\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new SevenSilikon\Api\APIKeysApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$createApiKeyRequest = new \SevenSilikon\Model\CreateApiKeyRequest(); // \SevenSilikon\Model\CreateApiKeyRequest

try {
    $result = $apiInstance->createApiKey($createApiKeyRequest);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling APIKeysApi->createApiKey: ', $e->getMessage(), PHP_EOL;
}

```

## API Endpoints

All URIs are relative to *https://api.7silikon.com*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*APIKeysApi* | [**createApiKey**](docs/Api/APIKeysApi.md#createapikey) | **POST** /v1/auth/api-keys | Create a persistent revocable 7s_live_... API key (shown once)
*APIKeysApi* | [**listApiKeys**](docs/Api/APIKeysApi.md#listapikeys) | **GET** /v1/auth/api-keys | List workspace Developer API keys (hashes &amp; secrets hidden)
*APIKeysApi* | [**revokeApiKey**](docs/Api/APIKeysApi.md#revokeapikey) | **DELETE** /v1/auth/api-keys | Revoke a Developer API key immediately
*AgentsApi* | [**createPublicWebRtcSession**](docs/Api/AgentsApi.md#createpublicwebrtcsession) | **POST** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
*AgentsApi* | [**createWebRtcSession**](docs/Api/AgentsApi.md#createwebrtcsession) | **POST** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed)
*AgentsApi* | [**listAgents**](docs/Api/AgentsApi.md#listagents) | **GET** /v1/agents | List active AI voice agents in the authenticated workspace
*AgentsApi* | [**listWebRtcSessions**](docs/Api/AgentsApi.md#listwebrtcsessions) | **GET** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent
*AuthApi* | [**getMe**](docs/Api/AuthApi.md#getme) | **GET** /v1/auth/me | Get authenticated profile, scopes &amp; wallet balance
*AuthApi* | [**login**](docs/Api/AuthApi.md#login) | **POST** /v1/auth/login | Login with email/password to obtain Bearer JWT tokens
*AuthApi* | [**refreshToken**](docs/Api/AuthApi.md#refreshtoken) | **POST** /v1/auth/refresh | Exchange a refreshToken for a fresh Bearer accessToken
*AuthApi* | [**register**](docs/Api/AuthApi.md#register) | **POST** /v1/auth/register | Register a developer workspace &amp; issue Bearer tokens
*SIPGatewayApi* | [**getSipGatewayConfig**](docs/Api/SIPGatewayApi.md#getsipgatewayconfig) | **GET** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key)
*SIPGatewayApi* | [**listSipGatewayNumbers**](docs/Api/SIPGatewayApi.md#listsipgatewaynumbers) | **GET** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway
*STTSwarnaApi* | [**getSttStreamUrl**](docs/Api/STTSwarnaApi.md#getsttstreamurl) | **GET** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL
*STTSwarnaApi* | [**transcribeAudio**](docs/Api/STTSwarnaApi.md#transcribeaudio) | **POST** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes
*TTSKuhuApi* | [**listTtsVoices**](docs/Api/TTSKuhuApi.md#listttsvoices) | **GET** /v1/tts/voices | List ready built-in &amp; workspace-cloned Kuhu TTS voices
*TTSKuhuApi* | [**streamTts**](docs/Api/TTSKuhuApi.md#streamtts) | **POST** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages
*VoiceCallsApi* | [**createOutboundCall**](docs/Api/VoiceCallsApi.md#createoutboundcall) | **POST** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call
*VoiceCallsApi* | [**getCall**](docs/Api/VoiceCallsApi.md#getcall) | **GET** /v1/calls/{id} | Fetch call details, transcript, sentiment &amp; recording URL
*VoiceCallsApi* | [**listCalls**](docs/Api/VoiceCallsApi.md#listcalls) | **GET** /v1/calls | List recent workspace calls

## Models

- [AgentSummary](docs/Model/AgentSummary.md)
- [AgentsListResponse](docs/Model/AgentsListResponse.md)
- [ApiKeySummary](docs/Model/ApiKeySummary.md)
- [ApiKeysListResponse](docs/Model/ApiKeysListResponse.md)
- [AuthTokenResponse](docs/Model/AuthTokenResponse.md)
- [AuthUserSummary](docs/Model/AuthUserSummary.md)
- [CallDetail](docs/Model/CallDetail.md)
- [CallDetailResponse](docs/Model/CallDetailResponse.md)
- [CallSummary](docs/Model/CallSummary.md)
- [CallsListResponse](docs/Model/CallsListResponse.md)
- [CreateApiKeyRequest](docs/Model/CreateApiKeyRequest.md)
- [CreateApiKeyResponse](docs/Model/CreateApiKeyResponse.md)
- [ErrorDetail](docs/Model/ErrorDetail.md)
- [ErrorResponse](docs/Model/ErrorResponse.md)
- [IceServer](docs/Model/IceServer.md)
- [LoginRequest](docs/Model/LoginRequest.md)
- [MeResponse](docs/Model/MeResponse.md)
- [MeUser](docs/Model/MeUser.md)
- [OutboundCallRequest](docs/Model/OutboundCallRequest.md)
- [OutboundCallResponse](docs/Model/OutboundCallResponse.md)
- [PublicWebRtcSessionRequest](docs/Model/PublicWebRtcSessionRequest.md)
- [RefreshTokenRequest](docs/Model/RefreshTokenRequest.md)
- [RegisterRequest](docs/Model/RegisterRequest.md)
- [RevokeApiKeyResponse](docs/Model/RevokeApiKeyResponse.md)
- [SipGatewayConfigResponse](docs/Model/SipGatewayConfigResponse.md)
- [SipGatewayNumbersResponse](docs/Model/SipGatewayNumbersResponse.md)
- [SttStreamResponse](docs/Model/SttStreamResponse.md)
- [SttTranscribeResponse](docs/Model/SttTranscribeResponse.md)
- [TtsStreamRequest](docs/Model/TtsStreamRequest.md)
- [TtsVoice](docs/Model/TtsVoice.md)
- [TtsVoicesResponse](docs/Model/TtsVoicesResponse.md)
- [WalletSummary](docs/Model/WalletSummary.md)
- [WebRtcSessionRequest](docs/Model/WebRtcSessionRequest.md)
- [WebRtcSessionResponse](docs/Model/WebRtcSessionResponse.md)
- [WebRtcSessionSummary](docs/Model/WebRtcSessionSummary.md)
- [WebRtcSessionsListResponse](docs/Model/WebRtcSessionsListResponse.md)

## Authorization

Authentication schemes defined for the API:
### BearerAuth

- **Type**: Bearer authentication (JWT or 7s_live_API_Key)

### EmbedKeyAuth

- **Type**: API key
- **API key parameter name**: x-embed-key
- **Location**: HTTP header


### SipAccountId

- **Type**: API key
- **API key parameter name**: x-account-id
- **Location**: HTTP header


### SipApiKey

- **Type**: API key
- **API key parameter name**: x-api-key
- **Location**: HTTP header


## Tests

To run the tests, use:

```bash
composer install
vendor/bin/phpunit
```

## Author

support@7silikon.com

## About this package

This PHP package is automatically generated by the [OpenAPI Generator](https://openapi-generator.tech) project:

- API version: `1.0.0`
    - Package version: `1.0.0`
    - Generator version: `7.12.0`
- Build package: `org.openapitools.codegen.languages.PhpClientCodegen`
