# MeResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**User** | [**MeUser**](MeUser.md) |  | 
**Wallet** | Pointer to [**WalletSummary**](WalletSummary.md) |  | [optional] 

## Methods

### NewMeResponse

`func NewMeResponse(ok bool, user MeUser, ) *MeResponse`

NewMeResponse instantiates a new MeResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewMeResponseWithDefaults

`func NewMeResponseWithDefaults() *MeResponse`

NewMeResponseWithDefaults instantiates a new MeResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *MeResponse) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *MeResponse) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *MeResponse) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetUser

`func (o *MeResponse) GetUser() MeUser`

GetUser returns the User field if non-nil, zero value otherwise.

### GetUserOk

`func (o *MeResponse) GetUserOk() (*MeUser, bool)`

GetUserOk returns a tuple with the User field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUser

`func (o *MeResponse) SetUser(v MeUser)`

SetUser sets User field to given value.


### GetWallet

`func (o *MeResponse) GetWallet() WalletSummary`

GetWallet returns the Wallet field if non-nil, zero value otherwise.

### GetWalletOk

`func (o *MeResponse) GetWalletOk() (*WalletSummary, bool)`

GetWalletOk returns a tuple with the Wallet field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWallet

`func (o *MeResponse) SetWallet(v WalletSummary)`

SetWallet sets Wallet field to given value.

### HasWallet

`func (o *MeResponse) HasWallet() bool`

HasWallet returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


