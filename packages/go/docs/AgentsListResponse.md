# AgentsListResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Agents** | [**[]AgentSummary**](AgentSummary.md) |  | 

## Methods

### NewAgentsListResponse

`func NewAgentsListResponse(ok bool, agents []AgentSummary, ) *AgentsListResponse`

NewAgentsListResponse instantiates a new AgentsListResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAgentsListResponseWithDefaults

`func NewAgentsListResponseWithDefaults() *AgentsListResponse`

NewAgentsListResponseWithDefaults instantiates a new AgentsListResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *AgentsListResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *AgentsListResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *AgentsListResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetAgents

`func (o *AgentsListResponse) GetAgents() []AgentSummary`

GetAgents returns the Agents field if non-nil, zero value otherwise.

### GetAgentsOk

`func (o *AgentsListResponse) GetAgentsOk() (*[]AgentSummary, bool)`

GetAgentsOk returns a tuple with the Agents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgents

`func (o *AgentsListResponse) SetAgents(v []AgentSummary)`

SetAgents sets Agents field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


