# CallDetail

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**CallId** | **string** |  | 
**RoomName** | **string** |  | 
**Direction** | **string** |  | 
**FromDid** | Pointer to **NullableString** |  | [optional] 
**To** | Pointer to **NullableString** |  | [optional] 
**CustomerName** | Pointer to **NullableString** |  | [optional] 
**AgentId** | Pointer to **NullableString** |  | [optional] 
**AgentName** | Pointer to **NullableString** |  | [optional] 
**Status** | **string** |  | 
**DurationSeconds** | **int32** |  | 
**Sentiment** | Pointer to **NullableString** |  | [optional] 
**StartedAt** | Pointer to **NullableTime** |  | [optional] 
**EndedAt** | Pointer to **NullableTime** |  | [optional] 
**Transcript** | Pointer to **map[string]interface{}** |  | [optional] 
**RecordingUrl** | Pointer to **NullableString** |  | [optional] 
**ExtractedVariables** | Pointer to **map[string]interface{}** |  | [optional] 

## Methods

### NewCallDetail

`func NewCallDetail(callId string, roomName string, direction string, status string, durationSeconds int32, ) *CallDetail`

NewCallDetail instantiates a new CallDetail object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewCallDetailWithDefaults

`func NewCallDetailWithDefaults() *CallDetail`

NewCallDetailWithDefaults instantiates a new CallDetail object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetCallId

`func (o *CallDetail) GetCallId() string`

GetCallId returns the CallId field if non-nil, zero value otherwise.

### GetCallIdOk

`func (o *CallDetail) GetCallIdOk() (*string, bool)`

GetCallIdOk returns a tuple with the CallId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCallId

`func (o *CallDetail) SetCallId(v string)`

SetCallId sets CallId field to given value.


### GetRoomName

`func (o *CallDetail) GetRoomName() string`

GetRoomName returns the RoomName field if non-nil, zero value otherwise.

### GetRoomNameOk

`func (o *CallDetail) GetRoomNameOk() (*string, bool)`

GetRoomNameOk returns a tuple with the RoomName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoomName

`func (o *CallDetail) SetRoomName(v string)`

SetRoomName sets RoomName field to given value.


### GetDirection

`func (o *CallDetail) GetDirection() string`

GetDirection returns the Direction field if non-nil, zero value otherwise.

### GetDirectionOk

`func (o *CallDetail) GetDirectionOk() (*string, bool)`

GetDirectionOk returns a tuple with the Direction field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDirection

`func (o *CallDetail) SetDirection(v string)`

SetDirection sets Direction field to given value.


### GetFromDid

`func (o *CallDetail) GetFromDid() string`

GetFromDid returns the FromDid field if non-nil, zero value otherwise.

### GetFromDidOk

`func (o *CallDetail) GetFromDidOk() (*string, bool)`

GetFromDidOk returns a tuple with the FromDid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFromDid

`func (o *CallDetail) SetFromDid(v string)`

SetFromDid sets FromDid field to given value.

### HasFromDid

`func (o *CallDetail) HasFromDid() bool`

HasFromDid returns a boolean if a field has been set.

### SetFromDidNil

`func (o *CallDetail) SetFromDidNil(b bool)`

 SetFromDidNil sets the value for FromDid to be an explicit nil

### UnsetFromDid
`func (o *CallDetail) UnsetFromDid()`

UnsetFromDid ensures that no value is present for FromDid, not even an explicit nil
### GetTo

`func (o *CallDetail) GetTo() string`

GetTo returns the To field if non-nil, zero value otherwise.

### GetToOk

`func (o *CallDetail) GetToOk() (*string, bool)`

GetToOk returns a tuple with the To field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTo

`func (o *CallDetail) SetTo(v string)`

SetTo sets To field to given value.

### HasTo

`func (o *CallDetail) HasTo() bool`

HasTo returns a boolean if a field has been set.

### SetToNil

`func (o *CallDetail) SetToNil(b bool)`

 SetToNil sets the value for To to be an explicit nil

### UnsetTo
`func (o *CallDetail) UnsetTo()`

UnsetTo ensures that no value is present for To, not even an explicit nil
### GetCustomerName

`func (o *CallDetail) GetCustomerName() string`

GetCustomerName returns the CustomerName field if non-nil, zero value otherwise.

### GetCustomerNameOk

`func (o *CallDetail) GetCustomerNameOk() (*string, bool)`

GetCustomerNameOk returns a tuple with the CustomerName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCustomerName

`func (o *CallDetail) SetCustomerName(v string)`

SetCustomerName sets CustomerName field to given value.

### HasCustomerName

`func (o *CallDetail) HasCustomerName() bool`

HasCustomerName returns a boolean if a field has been set.

### SetCustomerNameNil

`func (o *CallDetail) SetCustomerNameNil(b bool)`

 SetCustomerNameNil sets the value for CustomerName to be an explicit nil

### UnsetCustomerName
`func (o *CallDetail) UnsetCustomerName()`

UnsetCustomerName ensures that no value is present for CustomerName, not even an explicit nil
### GetAgentId

`func (o *CallDetail) GetAgentId() string`

GetAgentId returns the AgentId field if non-nil, zero value otherwise.

### GetAgentIdOk

`func (o *CallDetail) GetAgentIdOk() (*string, bool)`

GetAgentIdOk returns a tuple with the AgentId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentId

`func (o *CallDetail) SetAgentId(v string)`

SetAgentId sets AgentId field to given value.

### HasAgentId

`func (o *CallDetail) HasAgentId() bool`

HasAgentId returns a boolean if a field has been set.

### SetAgentIdNil

`func (o *CallDetail) SetAgentIdNil(b bool)`

 SetAgentIdNil sets the value for AgentId to be an explicit nil

### UnsetAgentId
`func (o *CallDetail) UnsetAgentId()`

UnsetAgentId ensures that no value is present for AgentId, not even an explicit nil
### GetAgentName

`func (o *CallDetail) GetAgentName() string`

GetAgentName returns the AgentName field if non-nil, zero value otherwise.

### GetAgentNameOk

`func (o *CallDetail) GetAgentNameOk() (*string, bool)`

GetAgentNameOk returns a tuple with the AgentName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentName

`func (o *CallDetail) SetAgentName(v string)`

SetAgentName sets AgentName field to given value.

### HasAgentName

`func (o *CallDetail) HasAgentName() bool`

HasAgentName returns a boolean if a field has been set.

### SetAgentNameNil

`func (o *CallDetail) SetAgentNameNil(b bool)`

 SetAgentNameNil sets the value for AgentName to be an explicit nil

### UnsetAgentName
`func (o *CallDetail) UnsetAgentName()`

UnsetAgentName ensures that no value is present for AgentName, not even an explicit nil
### GetStatus

`func (o *CallDetail) GetStatus() string`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *CallDetail) GetStatusOk() (*string, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *CallDetail) SetStatus(v string)`

SetStatus sets Status field to given value.


### GetDurationSeconds

`func (o *CallDetail) GetDurationSeconds() int32`

GetDurationSeconds returns the DurationSeconds field if non-nil, zero value otherwise.

### GetDurationSecondsOk

`func (o *CallDetail) GetDurationSecondsOk() (*int32, bool)`

GetDurationSecondsOk returns a tuple with the DurationSeconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDurationSeconds

`func (o *CallDetail) SetDurationSeconds(v int32)`

SetDurationSeconds sets DurationSeconds field to given value.


### GetSentiment

`func (o *CallDetail) GetSentiment() string`

GetSentiment returns the Sentiment field if non-nil, zero value otherwise.

### GetSentimentOk

`func (o *CallDetail) GetSentimentOk() (*string, bool)`

GetSentimentOk returns a tuple with the Sentiment field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSentiment

`func (o *CallDetail) SetSentiment(v string)`

SetSentiment sets Sentiment field to given value.

### HasSentiment

`func (o *CallDetail) HasSentiment() bool`

HasSentiment returns a boolean if a field has been set.

### SetSentimentNil

`func (o *CallDetail) SetSentimentNil(b bool)`

 SetSentimentNil sets the value for Sentiment to be an explicit nil

### UnsetSentiment
`func (o *CallDetail) UnsetSentiment()`

UnsetSentiment ensures that no value is present for Sentiment, not even an explicit nil
### GetStartedAt

`func (o *CallDetail) GetStartedAt() time.Time`

GetStartedAt returns the StartedAt field if non-nil, zero value otherwise.

### GetStartedAtOk

`func (o *CallDetail) GetStartedAtOk() (*time.Time, bool)`

GetStartedAtOk returns a tuple with the StartedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStartedAt

`func (o *CallDetail) SetStartedAt(v time.Time)`

SetStartedAt sets StartedAt field to given value.

### HasStartedAt

`func (o *CallDetail) HasStartedAt() bool`

HasStartedAt returns a boolean if a field has been set.

### SetStartedAtNil

`func (o *CallDetail) SetStartedAtNil(b bool)`

 SetStartedAtNil sets the value for StartedAt to be an explicit nil

### UnsetStartedAt
`func (o *CallDetail) UnsetStartedAt()`

UnsetStartedAt ensures that no value is present for StartedAt, not even an explicit nil
### GetEndedAt

`func (o *CallDetail) GetEndedAt() time.Time`

GetEndedAt returns the EndedAt field if non-nil, zero value otherwise.

### GetEndedAtOk

`func (o *CallDetail) GetEndedAtOk() (*time.Time, bool)`

GetEndedAtOk returns a tuple with the EndedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEndedAt

`func (o *CallDetail) SetEndedAt(v time.Time)`

SetEndedAt sets EndedAt field to given value.

### HasEndedAt

`func (o *CallDetail) HasEndedAt() bool`

HasEndedAt returns a boolean if a field has been set.

### SetEndedAtNil

`func (o *CallDetail) SetEndedAtNil(b bool)`

 SetEndedAtNil sets the value for EndedAt to be an explicit nil

### UnsetEndedAt
`func (o *CallDetail) UnsetEndedAt()`

UnsetEndedAt ensures that no value is present for EndedAt, not even an explicit nil
### GetTranscript

`func (o *CallDetail) GetTranscript() map[string]interface{}`

GetTranscript returns the Transcript field if non-nil, zero value otherwise.

### GetTranscriptOk

`func (o *CallDetail) GetTranscriptOk() (*map[string]interface{}, bool)`

GetTranscriptOk returns a tuple with the Transcript field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTranscript

`func (o *CallDetail) SetTranscript(v map[string]interface{})`

SetTranscript sets Transcript field to given value.

### HasTranscript

`func (o *CallDetail) HasTranscript() bool`

HasTranscript returns a boolean if a field has been set.

### SetTranscriptNil

`func (o *CallDetail) SetTranscriptNil(b bool)`

 SetTranscriptNil sets the value for Transcript to be an explicit nil

### UnsetTranscript
`func (o *CallDetail) UnsetTranscript()`

UnsetTranscript ensures that no value is present for Transcript, not even an explicit nil
### GetRecordingUrl

`func (o *CallDetail) GetRecordingUrl() string`

GetRecordingUrl returns the RecordingUrl field if non-nil, zero value otherwise.

### GetRecordingUrlOk

`func (o *CallDetail) GetRecordingUrlOk() (*string, bool)`

GetRecordingUrlOk returns a tuple with the RecordingUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecordingUrl

`func (o *CallDetail) SetRecordingUrl(v string)`

SetRecordingUrl sets RecordingUrl field to given value.

### HasRecordingUrl

`func (o *CallDetail) HasRecordingUrl() bool`

HasRecordingUrl returns a boolean if a field has been set.

### SetRecordingUrlNil

`func (o *CallDetail) SetRecordingUrlNil(b bool)`

 SetRecordingUrlNil sets the value for RecordingUrl to be an explicit nil

### UnsetRecordingUrl
`func (o *CallDetail) UnsetRecordingUrl()`

UnsetRecordingUrl ensures that no value is present for RecordingUrl, not even an explicit nil
### GetExtractedVariables

`func (o *CallDetail) GetExtractedVariables() map[string]interface{}`

GetExtractedVariables returns the ExtractedVariables field if non-nil, zero value otherwise.

### GetExtractedVariablesOk

`func (o *CallDetail) GetExtractedVariablesOk() (*map[string]interface{}, bool)`

GetExtractedVariablesOk returns a tuple with the ExtractedVariables field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExtractedVariables

`func (o *CallDetail) SetExtractedVariables(v map[string]interface{})`

SetExtractedVariables sets ExtractedVariables field to given value.

### HasExtractedVariables

`func (o *CallDetail) HasExtractedVariables() bool`

HasExtractedVariables returns a boolean if a field has been set.

### SetExtractedVariablesNil

`func (o *CallDetail) SetExtractedVariablesNil(b bool)`

 SetExtractedVariablesNil sets the value for ExtractedVariables to be an explicit nil

### UnsetExtractedVariables
`func (o *CallDetail) UnsetExtractedVariables()`

UnsetExtractedVariables ensures that no value is present for ExtractedVariables, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


