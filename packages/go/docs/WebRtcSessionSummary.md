# WebRtcSessionSummary

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**SessionId** | **string** |  | 
**RoomName** | **string** |  | 
**UserId** | **string** |  | 
**UserName** | Pointer to **NullableString** |  | [optional] 
**Status** | **string** |  | 
**DurationSeconds** | **int32** |  | 
**Summary** | Pointer to **NullableString** |  | [optional] 
**Sentiment** | Pointer to **NullableString** |  | [optional] 
**StartedAt** | Pointer to **NullableTime** |  | [optional] 
**EndedAt** | Pointer to **NullableTime** |  | [optional] 

## Methods

### NewWebRtcSessionSummary

`func NewWebRtcSessionSummary(sessionId string, roomName string, userId string, status string, durationSeconds int32, ) *WebRtcSessionSummary`

NewWebRtcSessionSummary instantiates a new WebRtcSessionSummary object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebRtcSessionSummaryWithDefaults

`func NewWebRtcSessionSummaryWithDefaults() *WebRtcSessionSummary`

NewWebRtcSessionSummaryWithDefaults instantiates a new WebRtcSessionSummary object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSessionId

`func (o *WebRtcSessionSummary) GetSessionId() string`

GetSessionId returns the SessionId field if non-nil, zero value otherwise.

### GetSessionIdOk

`func (o *WebRtcSessionSummary) GetSessionIdOk() (*string, bool)`

GetSessionIdOk returns a tuple with the SessionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSessionId

`func (o *WebRtcSessionSummary) SetSessionId(v string)`

SetSessionId sets SessionId field to given value.


### GetRoomName

`func (o *WebRtcSessionSummary) GetRoomName() string`

GetRoomName returns the RoomName field if non-nil, zero value otherwise.

### GetRoomNameOk

`func (o *WebRtcSessionSummary) GetRoomNameOk() (*string, bool)`

GetRoomNameOk returns a tuple with the RoomName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoomName

`func (o *WebRtcSessionSummary) SetRoomName(v string)`

SetRoomName sets RoomName field to given value.


### GetUserId

`func (o *WebRtcSessionSummary) GetUserId() string`

GetUserId returns the UserId field if non-nil, zero value otherwise.

### GetUserIdOk

`func (o *WebRtcSessionSummary) GetUserIdOk() (*string, bool)`

GetUserIdOk returns a tuple with the UserId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUserId

`func (o *WebRtcSessionSummary) SetUserId(v string)`

SetUserId sets UserId field to given value.


### GetUserName

`func (o *WebRtcSessionSummary) GetUserName() string`

GetUserName returns the UserName field if non-nil, zero value otherwise.

### GetUserNameOk

`func (o *WebRtcSessionSummary) GetUserNameOk() (*string, bool)`

GetUserNameOk returns a tuple with the UserName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUserName

`func (o *WebRtcSessionSummary) SetUserName(v string)`

SetUserName sets UserName field to given value.

### HasUserName

`func (o *WebRtcSessionSummary) HasUserName() bool`

HasUserName returns a boolean if a field has been set.

### SetUserNameNil

`func (o *WebRtcSessionSummary) SetUserNameNil(b bool)`

 SetUserNameNil sets the value for UserName to be an explicit nil

### UnsetUserName
`func (o *WebRtcSessionSummary) UnsetUserName()`

UnsetUserName ensures that no value is present for UserName, not even an explicit nil
### GetStatus

`func (o *WebRtcSessionSummary) GetStatus() string`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *WebRtcSessionSummary) GetStatusOk() (*string, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *WebRtcSessionSummary) SetStatus(v string)`

SetStatus sets Status field to given value.


### GetDurationSeconds

`func (o *WebRtcSessionSummary) GetDurationSeconds() int32`

GetDurationSeconds returns the DurationSeconds field if non-nil, zero value otherwise.

### GetDurationSecondsOk

`func (o *WebRtcSessionSummary) GetDurationSecondsOk() (*int32, bool)`

GetDurationSecondsOk returns a tuple with the DurationSeconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDurationSeconds

`func (o *WebRtcSessionSummary) SetDurationSeconds(v int32)`

SetDurationSeconds sets DurationSeconds field to given value.


### GetSummary

`func (o *WebRtcSessionSummary) GetSummary() string`

GetSummary returns the Summary field if non-nil, zero value otherwise.

### GetSummaryOk

`func (o *WebRtcSessionSummary) GetSummaryOk() (*string, bool)`

GetSummaryOk returns a tuple with the Summary field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSummary

`func (o *WebRtcSessionSummary) SetSummary(v string)`

SetSummary sets Summary field to given value.

### HasSummary

`func (o *WebRtcSessionSummary) HasSummary() bool`

HasSummary returns a boolean if a field has been set.

### SetSummaryNil

`func (o *WebRtcSessionSummary) SetSummaryNil(b bool)`

 SetSummaryNil sets the value for Summary to be an explicit nil

### UnsetSummary
`func (o *WebRtcSessionSummary) UnsetSummary()`

UnsetSummary ensures that no value is present for Summary, not even an explicit nil
### GetSentiment

`func (o *WebRtcSessionSummary) GetSentiment() string`

GetSentiment returns the Sentiment field if non-nil, zero value otherwise.

### GetSentimentOk

`func (o *WebRtcSessionSummary) GetSentimentOk() (*string, bool)`

GetSentimentOk returns a tuple with the Sentiment field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSentiment

`func (o *WebRtcSessionSummary) SetSentiment(v string)`

SetSentiment sets Sentiment field to given value.

### HasSentiment

`func (o *WebRtcSessionSummary) HasSentiment() bool`

HasSentiment returns a boolean if a field has been set.

### SetSentimentNil

`func (o *WebRtcSessionSummary) SetSentimentNil(b bool)`

 SetSentimentNil sets the value for Sentiment to be an explicit nil

### UnsetSentiment
`func (o *WebRtcSessionSummary) UnsetSentiment()`

UnsetSentiment ensures that no value is present for Sentiment, not even an explicit nil
### GetStartedAt

`func (o *WebRtcSessionSummary) GetStartedAt() time.Time`

GetStartedAt returns the StartedAt field if non-nil, zero value otherwise.

### GetStartedAtOk

`func (o *WebRtcSessionSummary) GetStartedAtOk() (*time.Time, bool)`

GetStartedAtOk returns a tuple with the StartedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStartedAt

`func (o *WebRtcSessionSummary) SetStartedAt(v time.Time)`

SetStartedAt sets StartedAt field to given value.

### HasStartedAt

`func (o *WebRtcSessionSummary) HasStartedAt() bool`

HasStartedAt returns a boolean if a field has been set.

### SetStartedAtNil

`func (o *WebRtcSessionSummary) SetStartedAtNil(b bool)`

 SetStartedAtNil sets the value for StartedAt to be an explicit nil

### UnsetStartedAt
`func (o *WebRtcSessionSummary) UnsetStartedAt()`

UnsetStartedAt ensures that no value is present for StartedAt, not even an explicit nil
### GetEndedAt

`func (o *WebRtcSessionSummary) GetEndedAt() time.Time`

GetEndedAt returns the EndedAt field if non-nil, zero value otherwise.

### GetEndedAtOk

`func (o *WebRtcSessionSummary) GetEndedAtOk() (*time.Time, bool)`

GetEndedAtOk returns a tuple with the EndedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEndedAt

`func (o *WebRtcSessionSummary) SetEndedAt(v time.Time)`

SetEndedAt sets EndedAt field to given value.

### HasEndedAt

`func (o *WebRtcSessionSummary) HasEndedAt() bool`

HasEndedAt returns a boolean if a field has been set.

### SetEndedAtNil

`func (o *WebRtcSessionSummary) SetEndedAtNil(b bool)`

 SetEndedAtNil sets the value for EndedAt to be an explicit nil

### UnsetEndedAt
`func (o *WebRtcSessionSummary) UnsetEndedAt()`

UnsetEndedAt ensures that no value is present for EndedAt, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


