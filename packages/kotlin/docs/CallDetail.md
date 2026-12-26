
# CallDetail

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **callId** | **kotlin.String** |  |  |
| **roomName** | **kotlin.String** |  |  |
| **direction** | [**inline**](#Direction) |  |  |
| **status** | **kotlin.String** |  |  |
| **durationSeconds** | **kotlin.Int** |  |  |
| **fromDid** | **kotlin.String** |  |  [optional] |
| **to** | **kotlin.String** |  |  [optional] |
| **customerName** | **kotlin.String** |  |  [optional] |
| **agentId** | **kotlin.String** |  |  [optional] |
| **agentName** | **kotlin.String** |  |  [optional] |
| **sentiment** | **kotlin.String** |  |  [optional] |
| **startedAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) |  |  [optional] |
| **endedAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) |  |  [optional] |
| **transcript** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) |  |  [optional] |
| **recordingUrl** | **kotlin.String** |  |  [optional] |
| **extractedVariables** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) |  |  [optional] |


<a id="Direction"></a>
## Enum: direction
| Name | Value |
| ---- | ----- |
| direction | inbound, outbound |



