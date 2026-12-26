# WebRtcSessionsListResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**AgentId** | **string** |  | 
**Sessions** | [**[]WebRtcSessionSummary**](WebRtcSessionSummary.md) |  | 

## Methods

### NewWebRtcSessionsListResponse

`func NewWebRtcSessionsListResponse(ok bool, agentId string, sessions []WebRtcSessionSummary, ) *WebRtcSessionsListResponse`

NewWebRtcSessionsListResponse instantiates a new WebRtcSessionsListResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebRtcSessionsListResponseWithDefaults

`func NewWebRtcSessionsListResponseWithDefaults() *WebRtcSessionsListResponse`

NewWebRtcSessionsListResponseWithDefaults instantiates a new WebRtcSessionsListResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *WebRtcSessionsListResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *WebRtcSessionsListResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *WebRtcSessionsListResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetAgentId

`func (o *WebRtcSessionsListResponse) GetAgentId() string`

GetAgentId returns the AgentId field if non-nil, zero value otherwise.

### GetAgentIdOk

`func (o *WebRtcSessionsListResponse) GetAgentIdOk() (*string, bool)`

GetAgentIdOk returns a tuple with the AgentId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentId

`func (o *WebRtcSessionsListResponse) SetAgentId(v string)`

SetAgentId sets AgentId field to given value.


### GetSessions

`func (o *WebRtcSessionsListResponse) GetSessions() []WebRtcSessionSummary`

GetSessions returns the Sessions field if non-nil, zero value otherwise.

### GetSessionsOk

`func (o *WebRtcSessionsListResponse) GetSessionsOk() (*[]WebRtcSessionSummary, bool)`

GetSessionsOk returns a tuple with the Sessions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSessions

`func (o *WebRtcSessionsListResponse) SetSessions(v []WebRtcSessionSummary)`

SetSessions sets Sessions field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


