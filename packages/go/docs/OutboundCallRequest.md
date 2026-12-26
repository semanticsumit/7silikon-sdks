# OutboundCallRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**To** | **string** |  | 
**FromDid** | Pointer to **string** |  | [optional] 
**AgentId** | **string** |  | 
**CustomerName** | Pointer to **string** |  | [optional] 
**PreferredLanguage** | Pointer to **string** |  | [optional] 
**CustomVars** | Pointer to **map[string]interface{}** |  | [optional] 

## Methods

### NewOutboundCallRequest

`func NewOutboundCallRequest(to string, agentId string, ) *OutboundCallRequest`

NewOutboundCallRequest instantiates a new OutboundCallRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewOutboundCallRequestWithDefaults

`func NewOutboundCallRequestWithDefaults() *OutboundCallRequest`

NewOutboundCallRequestWithDefaults instantiates a new OutboundCallRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTo

`func (o *OutboundCallRequest) GetTo() string`

GetTo returns the To field if non-nil, zero value otherwise.

### GetToOk

`func (o *OutboundCallRequest) GetToOk() (*string, bool)`

GetToOk returns a tuple with the To field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTo

`func (o *OutboundCallRequest) SetTo(v string)`

SetTo sets To field to given value.


### GetFromDid

`func (o *OutboundCallRequest) GetFromDid() string`

GetFromDid returns the FromDid field if non-nil, zero value otherwise.

### GetFromDidOk

`func (o *OutboundCallRequest) GetFromDidOk() (*string, bool)`

GetFromDidOk returns a tuple with the FromDid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFromDid

`func (o *OutboundCallRequest) SetFromDid(v string)`

SetFromDid sets FromDid field to given value.

### HasFromDid

`func (o *OutboundCallRequest) HasFromDid() bool`

HasFromDid returns a boolean if a field has been set.

### GetAgentId

`func (o *OutboundCallRequest) GetAgentId() string`

GetAgentId returns the AgentId field if non-nil, zero value otherwise.

### GetAgentIdOk

`func (o *OutboundCallRequest) GetAgentIdOk() (*string, bool)`

GetAgentIdOk returns a tuple with the AgentId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentId

`func (o *OutboundCallRequest) SetAgentId(v string)`

SetAgentId sets AgentId field to given value.


### GetCustomerName

`func (o *OutboundCallRequest) GetCustomerName() string`

GetCustomerName returns the CustomerName field if non-nil, zero value otherwise.

### GetCustomerNameOk

`func (o *OutboundCallRequest) GetCustomerNameOk() (*string, bool)`

GetCustomerNameOk returns a tuple with the CustomerName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCustomerName

`func (o *OutboundCallRequest) SetCustomerName(v string)`

SetCustomerName sets CustomerName field to given value.

### HasCustomerName

`func (o *OutboundCallRequest) HasCustomerName() bool`

HasCustomerName returns a boolean if a field has been set.

### GetPreferredLanguage

`func (o *OutboundCallRequest) GetPreferredLanguage() string`

GetPreferredLanguage returns the PreferredLanguage field if non-nil, zero value otherwise.

### GetPreferredLanguageOk

`func (o *OutboundCallRequest) GetPreferredLanguageOk() (*string, bool)`

GetPreferredLanguageOk returns a tuple with the PreferredLanguage field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPreferredLanguage

`func (o *OutboundCallRequest) SetPreferredLanguage(v string)`

SetPreferredLanguage sets PreferredLanguage field to given value.

### HasPreferredLanguage

`func (o *OutboundCallRequest) HasPreferredLanguage() bool`

HasPreferredLanguage returns a boolean if a field has been set.

### GetCustomVars

`func (o *OutboundCallRequest) GetCustomVars() map[string]interface{}`

GetCustomVars returns the CustomVars field if non-nil, zero value otherwise.

### GetCustomVarsOk

`func (o *OutboundCallRequest) GetCustomVarsOk() (*map[string]interface{}, bool)`

GetCustomVarsOk returns a tuple with the CustomVars field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCustomVars

`func (o *OutboundCallRequest) SetCustomVars(v map[string]interface{})`

SetCustomVars sets CustomVars field to given value.

### HasCustomVars

`func (o *OutboundCallRequest) HasCustomVars() bool`

HasCustomVars returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


