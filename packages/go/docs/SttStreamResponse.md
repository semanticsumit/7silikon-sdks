# SttStreamResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**WsUrl** | **string** |  | 
**Protocol** | **string** |  | 
**RecommendedChunkMs** | **int32** |  | 
**Encoding** | **string** |  | 

## Methods

### NewSttStreamResponse

`func NewSttStreamResponse(ok bool, wsUrl string, protocol string, recommendedChunkMs int32, encoding string, ) *SttStreamResponse`

NewSttStreamResponse instantiates a new SttStreamResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSttStreamResponseWithDefaults

`func NewSttStreamResponseWithDefaults() *SttStreamResponse`

NewSttStreamResponseWithDefaults instantiates a new SttStreamResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *SttStreamResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *SttStreamResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *SttStreamResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetWsUrl

`func (o *SttStreamResponse) GetWsUrl() string`

GetWsUrl returns the WsUrl field if non-nil, zero value otherwise.

### GetWsUrlOk

`func (o *SttStreamResponse) GetWsUrlOk() (*string, bool)`

GetWsUrlOk returns a tuple with the WsUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWsUrl

`func (o *SttStreamResponse) SetWsUrl(v string)`

SetWsUrl sets WsUrl field to given value.


### GetProtocol

`func (o *SttStreamResponse) GetProtocol() string`

GetProtocol returns the Protocol field if non-nil, zero value otherwise.

### GetProtocolOk

`func (o *SttStreamResponse) GetProtocolOk() (*string, bool)`

GetProtocolOk returns a tuple with the Protocol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProtocol

`func (o *SttStreamResponse) SetProtocol(v string)`

SetProtocol sets Protocol field to given value.


### GetRecommendedChunkMs

`func (o *SttStreamResponse) GetRecommendedChunkMs() int32`

GetRecommendedChunkMs returns the RecommendedChunkMs field if non-nil, zero value otherwise.

### GetRecommendedChunkMsOk

`func (o *SttStreamResponse) GetRecommendedChunkMsOk() (*int32, bool)`

GetRecommendedChunkMsOk returns a tuple with the RecommendedChunkMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRecommendedChunkMs

`func (o *SttStreamResponse) SetRecommendedChunkMs(v int32)`

SetRecommendedChunkMs sets RecommendedChunkMs field to given value.


### GetEncoding

`func (o *SttStreamResponse) GetEncoding() string`

GetEncoding returns the Encoding field if non-nil, zero value otherwise.

### GetEncodingOk

`func (o *SttStreamResponse) GetEncodingOk() (*string, bool)`

GetEncodingOk returns a tuple with the Encoding field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEncoding

`func (o *SttStreamResponse) SetEncoding(v string)`

SetEncoding sets Encoding field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


