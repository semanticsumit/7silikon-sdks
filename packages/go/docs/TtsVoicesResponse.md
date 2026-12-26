# TtsVoicesResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Voices** | [**[]TtsVoice**](TtsVoice.md) |  | 

## Methods

### NewTtsVoicesResponse

`func NewTtsVoicesResponse(ok bool, voices []TtsVoice, ) *TtsVoicesResponse`

NewTtsVoicesResponse instantiates a new TtsVoicesResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTtsVoicesResponseWithDefaults

`func NewTtsVoicesResponseWithDefaults() *TtsVoicesResponse`

NewTtsVoicesResponseWithDefaults instantiates a new TtsVoicesResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *TtsVoicesResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *TtsVoicesResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *TtsVoicesResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetVoices

`func (o *TtsVoicesResponse) GetVoices() []TtsVoice`

GetVoices returns the Voices field if non-nil, zero value otherwise.

### GetVoicesOk

`func (o *TtsVoicesResponse) GetVoicesOk() (*[]TtsVoice, bool)`

GetVoicesOk returns a tuple with the Voices field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVoices

`func (o *TtsVoicesResponse) SetVoices(v []TtsVoice)`

SetVoices sets Voices field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


