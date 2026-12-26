# WebRtcSessionRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**UserId** | Pointer to **string** |  | [optional] 
**UserName** | Pointer to **string** |  | [optional] 
**Language** | Pointer to **string** |  | [optional] 
**MaxSessionSeconds** | Pointer to **int32** |  | [optional] 
**CustomVars** | Pointer to **map[string]interface{}** |  | [optional] 

## Methods

### NewWebRtcSessionRequest

`func NewWebRtcSessionRequest() *WebRtcSessionRequest`

NewWebRtcSessionRequest instantiates a new WebRtcSessionRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebRtcSessionRequestWithDefaults

`func NewWebRtcSessionRequestWithDefaults() *WebRtcSessionRequest`

NewWebRtcSessionRequestWithDefaults instantiates a new WebRtcSessionRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetUserId

`func (o *WebRtcSessionRequest) GetUserId() string`

GetUserId returns the UserId field if non-nil, zero value otherwise.

### GetUserIdOk

`func (o *WebRtcSessionRequest) GetUserIdOk() (*string, bool)`

GetUserIdOk returns a tuple with the UserId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUserId

`func (o *WebRtcSessionRequest) SetUserId(v string)`

SetUserId sets UserId field to given value.

### HasUserId

`func (o *WebRtcSessionRequest) HasUserId() bool`

HasUserId returns a boolean if a field has been set.

### GetUserName

`func (o *WebRtcSessionRequest) GetUserName() string`

GetUserName returns the UserName field if non-nil, zero value otherwise.

### GetUserNameOk

`func (o *WebRtcSessionRequest) GetUserNameOk() (*string, bool)`

GetUserNameOk returns a tuple with the UserName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUserName

`func (o *WebRtcSessionRequest) SetUserName(v string)`

SetUserName sets UserName field to given value.

### HasUserName

`func (o *WebRtcSessionRequest) HasUserName() bool`

HasUserName returns a boolean if a field has been set.

### GetLanguage

`func (o *WebRtcSessionRequest) GetLanguage() string`

GetLanguage returns the Language field if non-nil, zero value otherwise.

### GetLanguageOk

`func (o *WebRtcSessionRequest) GetLanguageOk() (*string, bool)`

GetLanguageOk returns a tuple with the Language field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLanguage

`func (o *WebRtcSessionRequest) SetLanguage(v string)`

SetLanguage sets Language field to given value.

### HasLanguage

`func (o *WebRtcSessionRequest) HasLanguage() bool`

HasLanguage returns a boolean if a field has been set.

### GetMaxSessionSeconds

`func (o *WebRtcSessionRequest) GetMaxSessionSeconds() int32`

GetMaxSessionSeconds returns the MaxSessionSeconds field if non-nil, zero value otherwise.

### GetMaxSessionSecondsOk

`func (o *WebRtcSessionRequest) GetMaxSessionSecondsOk() (*int32, bool)`

GetMaxSessionSecondsOk returns a tuple with the MaxSessionSeconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMaxSessionSeconds

`func (o *WebRtcSessionRequest) SetMaxSessionSeconds(v int32)`

SetMaxSessionSeconds sets MaxSessionSeconds field to given value.

### HasMaxSessionSeconds

`func (o *WebRtcSessionRequest) HasMaxSessionSeconds() bool`

HasMaxSessionSeconds returns a boolean if a field has been set.

### GetCustomVars

`func (o *WebRtcSessionRequest) GetCustomVars() map[string]interface{}`

GetCustomVars returns the CustomVars field if non-nil, zero value otherwise.

### GetCustomVarsOk

`func (o *WebRtcSessionRequest) GetCustomVarsOk() (*map[string]interface{}, bool)`

GetCustomVarsOk returns a tuple with the CustomVars field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCustomVars

`func (o *WebRtcSessionRequest) SetCustomVars(v map[string]interface{})`

SetCustomVars sets CustomVars field to given value.

### HasCustomVars

`func (o *WebRtcSessionRequest) HasCustomVars() bool`

HasCustomVars returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


