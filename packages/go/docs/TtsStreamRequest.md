# TtsStreamRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Text** | **string** |  | 
**Language** | Pointer to **string** |  | [optional] 
**Voice** | Pointer to **string** |  | [optional] 
**Format** | Pointer to **string** |  | [optional] [default to "wav"]

## Methods

### NewTtsStreamRequest

`func NewTtsStreamRequest(text string, ) *TtsStreamRequest`

NewTtsStreamRequest instantiates a new TtsStreamRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTtsStreamRequestWithDefaults

`func NewTtsStreamRequestWithDefaults() *TtsStreamRequest`

NewTtsStreamRequestWithDefaults instantiates a new TtsStreamRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetText

`func (o *TtsStreamRequest) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *TtsStreamRequest) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *TtsStreamRequest) SetText(v string)`

SetText sets Text field to given value.


### GetLanguage

`func (o *TtsStreamRequest) GetLanguage() string`

GetLanguage returns the Language field if non-nil, zero value otherwise.

### GetLanguageOk

`func (o *TtsStreamRequest) GetLanguageOk() (*string, bool)`

GetLanguageOk returns a tuple with the Language field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLanguage

`func (o *TtsStreamRequest) SetLanguage(v string)`

SetLanguage sets Language field to given value.

### HasLanguage

`func (o *TtsStreamRequest) HasLanguage() bool`

HasLanguage returns a boolean if a field has been set.

### GetVoice

`func (o *TtsStreamRequest) GetVoice() string`

GetVoice returns the Voice field if non-nil, zero value otherwise.

### GetVoiceOk

`func (o *TtsStreamRequest) GetVoiceOk() (*string, bool)`

GetVoiceOk returns a tuple with the Voice field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVoice

`func (o *TtsStreamRequest) SetVoice(v string)`

SetVoice sets Voice field to given value.

### HasVoice

`func (o *TtsStreamRequest) HasVoice() bool`

HasVoice returns a boolean if a field has been set.

### GetFormat

`func (o *TtsStreamRequest) GetFormat() string`

GetFormat returns the Format field if non-nil, zero value otherwise.

### GetFormatOk

`func (o *TtsStreamRequest) GetFormatOk() (*string, bool)`

GetFormatOk returns a tuple with the Format field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFormat

`func (o *TtsStreamRequest) SetFormat(v string)`

SetFormat sets Format field to given value.

### HasFormat

`func (o *TtsStreamRequest) HasFormat() bool`

HasFormat returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


