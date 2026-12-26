# ApiKeysListResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Keys** | [**[]ApiKeySummary**](ApiKeySummary.md) |  | 

## Methods

### NewApiKeysListResponse

`func NewApiKeysListResponse(ok bool, keys []ApiKeySummary, ) *ApiKeysListResponse`

NewApiKeysListResponse instantiates a new ApiKeysListResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewApiKeysListResponseWithDefaults

`func NewApiKeysListResponseWithDefaults() *ApiKeysListResponse`

NewApiKeysListResponseWithDefaults instantiates a new ApiKeysListResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *ApiKeysListResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *ApiKeysListResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *ApiKeysListResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetKeys

`func (o *ApiKeysListResponse) GetKeys() []ApiKeySummary`

GetKeys returns the Keys field if non-nil, zero value otherwise.

### GetKeysOk

`func (o *ApiKeysListResponse) GetKeysOk() (*[]ApiKeySummary, bool)`

GetKeysOk returns a tuple with the Keys field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKeys

`func (o *ApiKeysListResponse) SetKeys(v []ApiKeySummary)`

SetKeys sets Keys field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


