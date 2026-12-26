# WalletSummary


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**balance_inr** | **float** |  | 
**currency** | **str** |  | 

## Example

```python
from sevensilikon.models.wallet_summary import WalletSummary

# TODO update the JSON string below
json = "{}"
# create an instance of WalletSummary from a JSON string
wallet_summary_instance = WalletSummary.from_json(json)
# print the JSON string representation of the object
print(WalletSummary.to_json())

# convert the object into a dict
wallet_summary_dict = wallet_summary_instance.to_dict()
# create an instance of WalletSummary from a dict
wallet_summary_from_dict = WalletSummary.from_dict(wallet_summary_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


