

# CallDetail


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**callId** | **String** |  |  |
|**roomName** | **String** |  |  |
|**direction** | [**DirectionEnum**](#DirectionEnum) |  |  |
|**fromDid** | **String** |  |  [optional] |
|**to** | **String** |  |  [optional] |
|**customerName** | **String** |  |  [optional] |
|**agentId** | **String** |  |  [optional] |
|**agentName** | **String** |  |  [optional] |
|**status** | **String** |  |  |
|**durationSeconds** | **Integer** |  |  |
|**sentiment** | **String** |  |  [optional] |
|**startedAt** | **OffsetDateTime** |  |  [optional] |
|**endedAt** | **OffsetDateTime** |  |  [optional] |
|**transcript** | **Map&lt;String, Object&gt;** |  |  [optional] |
|**recordingUrl** | **String** |  |  [optional] |
|**extractedVariables** | **Map&lt;String, Object&gt;** |  |  [optional] |



## Enum: DirectionEnum

| Name | Value |
|---- | -----|
| INBOUND | &quot;inbound&quot; |
| OUTBOUND | &quot;outbound&quot; |



