# CallDetailResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Call** | [**CallDetail**](CallDetail.md) |  | 

## Methods

### NewCallDetailResponse

`func NewCallDetailResponse(ok bool, call CallDetail, ) *CallDetailResponse`

NewCallDetailResponse instantiates a new CallDetailResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewCallDetailResponseWithDefaults

`func NewCallDetailResponseWithDefaults() *CallDetailResponse`

NewCallDetailResponseWithDefaults instantiates a new CallDetailResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *CallDetailResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *CallDetailResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *CallDetailResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetCall

`func (o *CallDetailResponse) GetCall() CallDetail`

GetCall returns the Call field if non-nil, zero value otherwise.

### GetCallOk

`func (o *CallDetailResponse) GetCallOk() (*CallDetail, bool)`

GetCallOk returns a tuple with the Call field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCall

`func (o *CallDetailResponse) SetCall(v CallDetail)`

SetCall sets Call field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


