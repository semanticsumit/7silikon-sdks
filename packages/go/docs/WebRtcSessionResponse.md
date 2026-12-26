# WebRtcSessionResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**SessionId** | **string** |  | 
**RoomName** | **string** |  | 
**Token** | **string** |  | 
**ServerUrl** | **string** |  | 
**ExpiresInSeconds** | **int32** |  | 
**MaxSessionSeconds** | **int32** |  | 
**IceServers** | Pointer to [**[]IceServer**](IceServer.md) |  | [optional] 
**WidgetConfig** | Pointer to **map[string]interface{}** |  | [optional] 

## Methods

### NewWebRtcSessionResponse

`func NewWebRtcSessionResponse(ok bool, sessionId string, roomName string, token string, serverUrl string, expiresInSeconds int32, maxSessionSeconds int32, ) *WebRtcSessionResponse`

NewWebRtcSessionResponse instantiates a new WebRtcSessionResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebRtcSessionResponseWithDefaults

`func NewWebRtcSessionResponseWithDefaults() *WebRtcSessionResponse`

NewWebRtcSessionResponseWithDefaults instantiates a new WebRtcSessionResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *WebRtcSessionResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *WebRtcSessionResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *WebRtcSessionResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetSessionId

`func (o *WebRtcSessionResponse) GetSessionId() string`

GetSessionId returns the SessionId field if non-nil, zero value otherwise.

### GetSessionIdOk

`func (o *WebRtcSessionResponse) GetSessionIdOk() (*string, bool)`

GetSessionIdOk returns a tuple with the SessionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSessionId

`func (o *WebRtcSessionResponse) SetSessionId(v string)`

SetSessionId sets SessionId field to given value.


### GetRoomName

`func (o *WebRtcSessionResponse) GetRoomName() string`

GetRoomName returns the RoomName field if non-nil, zero value otherwise.

### GetRoomNameOk

`func (o *WebRtcSessionResponse) GetRoomNameOk() (*string, bool)`

GetRoomNameOk returns a tuple with the RoomName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoomName

`func (o *WebRtcSessionResponse) SetRoomName(v string)`

SetRoomName sets RoomName field to given value.


### GetToken

`func (o *WebRtcSessionResponse) GetToken() string`

GetToken returns the Token field if non-nil, zero value otherwise.

### GetTokenOk

`func (o *WebRtcSessionResponse) GetTokenOk() (*string, bool)`

GetTokenOk returns a tuple with the Token field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetToken

`func (o *WebRtcSessionResponse) SetToken(v string)`

SetToken sets Token field to given value.


### GetServerUrl

`func (o *WebRtcSessionResponse) GetServerUrl() string`

GetServerUrl returns the ServerUrl field if non-nil, zero value otherwise.

### GetServerUrlOk

`func (o *WebRtcSessionResponse) GetServerUrlOk() (*string, bool)`

GetServerUrlOk returns a tuple with the ServerUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetServerUrl

`func (o *WebRtcSessionResponse) SetServerUrl(v string)`

SetServerUrl sets ServerUrl field to given value.


### GetExpiresInSeconds

`func (o *WebRtcSessionResponse) GetExpiresInSeconds() int32`

GetExpiresInSeconds returns the ExpiresInSeconds field if non-nil, zero value otherwise.

### GetExpiresInSecondsOk

`func (o *WebRtcSessionResponse) GetExpiresInSecondsOk() (*int32, bool)`

GetExpiresInSecondsOk returns a tuple with the ExpiresInSeconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExpiresInSeconds

`func (o *WebRtcSessionResponse) SetExpiresInSeconds(v int32)`

SetExpiresInSeconds sets ExpiresInSeconds field to given value.


### GetMaxSessionSeconds

`func (o *WebRtcSessionResponse) GetMaxSessionSeconds() int32`

GetMaxSessionSeconds returns the MaxSessionSeconds field if non-nil, zero value otherwise.

### GetMaxSessionSecondsOk

`func (o *WebRtcSessionResponse) GetMaxSessionSecondsOk() (*int32, bool)`

GetMaxSessionSecondsOk returns a tuple with the MaxSessionSeconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMaxSessionSeconds

`func (o *WebRtcSessionResponse) SetMaxSessionSeconds(v int32)`

SetMaxSessionSeconds sets MaxSessionSeconds field to given value.


### GetIceServers

`func (o *WebRtcSessionResponse) GetIceServers() []IceServer`

GetIceServers returns the IceServers field if non-nil, zero value otherwise.

### GetIceServersOk

`func (o *WebRtcSessionResponse) GetIceServersOk() (*[]IceServer, bool)`

GetIceServersOk returns a tuple with the IceServers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIceServers

`func (o *WebRtcSessionResponse) SetIceServers(v []IceServer)`

SetIceServers sets IceServers field to given value.

### HasIceServers

`func (o *WebRtcSessionResponse) HasIceServers() bool`

HasIceServers returns a boolean if a field has been set.

### GetWidgetConfig

`func (o *WebRtcSessionResponse) GetWidgetConfig() map[string]interface{}`

GetWidgetConfig returns the WidgetConfig field if non-nil, zero value otherwise.

### GetWidgetConfigOk

`func (o *WebRtcSessionResponse) GetWidgetConfigOk() (*map[string]interface{}, bool)`

GetWidgetConfigOk returns a tuple with the WidgetConfig field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWidgetConfig

`func (o *WebRtcSessionResponse) SetWidgetConfig(v map[string]interface{})`

SetWidgetConfig sets WidgetConfig field to given value.

### HasWidgetConfig

`func (o *WebRtcSessionResponse) HasWidgetConfig() bool`

HasWidgetConfig returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


