# AgentSummary

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Name** | **string** |  | 
**Role** | Pointer to **NullableString** |  | [optional] 
**Language** | **string** |  | 
**Direction** | **string** |  | 
**Status** | **string** |  | 

## Methods

### NewAgentSummary

`func NewAgentSummary(id string, name string, language string, direction string, status string, ) *AgentSummary`

NewAgentSummary instantiates a new AgentSummary object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAgentSummaryWithDefaults

`func NewAgentSummaryWithDefaults() *AgentSummary`

NewAgentSummaryWithDefaults instantiates a new AgentSummary object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *AgentSummary) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *AgentSummary) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *AgentSummary) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *AgentSummary) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *AgentSummary) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *AgentSummary) SetName(v string)`

SetName sets Name field to given value.


### GetRole

`func (o *AgentSummary) GetRole() string`

GetRole returns the Role field if non-nil, zero value otherwise.

### GetRoleOk

`func (o *AgentSummary) GetRoleOk() (*string, bool)`

GetRoleOk returns a tuple with the Role field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRole

`func (o *AgentSummary) SetRole(v string)`

SetRole sets Role field to given value.

### HasRole

`func (o *AgentSummary) HasRole() bool`

HasRole returns a boolean if a field has been set.

### SetRoleNil

`func (o *AgentSummary) SetRoleNil(b bool)`

 SetRoleNil sets the value for Role to be an explicit nil

### UnsetRole
`func (o *AgentSummary) UnsetRole()`

UnsetRole ensures that no value is present for Role, not even an explicit nil
### GetLanguage

`func (o *AgentSummary) GetLanguage() string`

GetLanguage returns the Language field if non-nil, zero value otherwise.

### GetLanguageOk

`func (o *AgentSummary) GetLanguageOk() (*string, bool)`

GetLanguageOk returns a tuple with the Language field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLanguage

`func (o *AgentSummary) SetLanguage(v string)`

SetLanguage sets Language field to given value.


### GetDirection

`func (o *AgentSummary) GetDirection() string`

GetDirection returns the Direction field if non-nil, zero value otherwise.

### GetDirectionOk

`func (o *AgentSummary) GetDirectionOk() (*string, bool)`

GetDirectionOk returns a tuple with the Direction field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDirection

`func (o *AgentSummary) SetDirection(v string)`

SetDirection sets Direction field to given value.


### GetStatus

`func (o *AgentSummary) GetStatus() string`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *AgentSummary) GetStatusOk() (*string, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *AgentSummary) SetStatus(v string)`

SetStatus sets Status field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


