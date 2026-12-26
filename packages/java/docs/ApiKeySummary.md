

# ApiKeySummary


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**name** | **String** |  |  |
|**prefix** | **String** |  |  |
|**scopes** | [**List&lt;ScopesEnum&gt;**](#List&lt;ScopesEnum&gt;) |  |  |
|**expiresAt** | **OffsetDateTime** |  |  [optional] |
|**lastUsedAt** | **OffsetDateTime** |  |  [optional] |
|**revokedAt** | **OffsetDateTime** |  |  [optional] |
|**createdAt** | **OffsetDateTime** |  |  [optional] |



## Enum: List&lt;ScopesEnum&gt;

| Name | Value |
|---- | -----|
| TTS | &quot;tts&quot; |
| STT | &quot;stt&quot; |
| CALLS | &quot;calls&quot; |
| AGENTS | &quot;agents&quot; |
| INGEST | &quot;ingest&quot; |



