# CreateApiKeyResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**ApiKey** | **string** |  | 
**Warning** | **string** |  | 
**Key** | [**ApiKeySummary**](ApiKeySummary.md) |  | 

## Methods

### NewCreateApiKeyResponse

`func NewCreateApiKeyResponse(ok bool, apiKey string, warning string, key ApiKeySummary, ) *CreateApiKeyResponse`

NewCreateApiKeyResponse instantiates a new CreateApiKeyResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewCreateApiKeyResponseWithDefaults

`func NewCreateApiKeyResponseWithDefaults() *CreateApiKeyResponse`

NewCreateApiKeyResponseWithDefaults instantiates a new CreateApiKeyResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *CreateApiKeyResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *CreateApiKeyResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *CreateApiKeyResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetApiKey

`func (o *CreateApiKeyResponse) GetApiKey() string`

GetApiKey returns the ApiKey field if non-nil, zero value otherwise.

### GetApiKeyOk

`func (o *CreateApiKeyResponse) GetApiKeyOk() (*string, bool)`

GetApiKeyOk returns a tuple with the ApiKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApiKey

`func (o *CreateApiKeyResponse) SetApiKey(v string)`

SetApiKey sets ApiKey field to given value.


### GetWarning

`func (o *CreateApiKeyResponse) GetWarning() string`

GetWarning returns the Warning field if non-nil, zero value otherwise.

### GetWarningOk

`func (o *CreateApiKeyResponse) GetWarningOk() (*string, bool)`

GetWarningOk returns a tuple with the Warning field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWarning

`func (o *CreateApiKeyResponse) SetWarning(v string)`

SetWarning sets Warning field to given value.


### GetKey

`func (o *CreateApiKeyResponse) GetKey() ApiKeySummary`

GetKey returns the Key field if non-nil, zero value otherwise.

### GetKeyOk

`func (o *CreateApiKeyResponse) GetKeyOk() (*ApiKeySummary, bool)`

GetKeyOk returns a tuple with the Key field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKey

`func (o *CreateApiKeyResponse) SetKey(v ApiKeySummary)`

SetKey sets Key field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


