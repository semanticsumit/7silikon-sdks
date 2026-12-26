# CallsListResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Calls** | [**[]CallSummary**](CallSummary.md) |  | 

## Methods

### NewCallsListResponse

`func NewCallsListResponse(ok bool, calls []CallSummary, ) *CallsListResponse`

NewCallsListResponse instantiates a new CallsListResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewCallsListResponseWithDefaults

`func NewCallsListResponseWithDefaults() *CallsListResponse`

NewCallsListResponseWithDefaults instantiates a new CallsListResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *CallsListResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *CallsListResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *CallsListResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetCalls

`func (o *CallsListResponse) GetCalls() []CallSummary`

GetCalls returns the Calls field if non-nil, zero value otherwise.

### GetCallsOk

`func (o *CallsListResponse) GetCallsOk() (*[]CallSummary, bool)`

GetCallsOk returns a tuple with the Calls field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCalls

`func (o *CallsListResponse) SetCalls(v []CallSummary)`

SetCalls sets Calls field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


