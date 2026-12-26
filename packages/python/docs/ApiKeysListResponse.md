# ApiKeysListResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**keys** | [**List[ApiKeySummary]**](ApiKeySummary.md) |  | 

## Example

```python
from sevensilikon.models.api_keys_list_response import ApiKeysListResponse

# TODO update the JSON string below
json = "{}"
# create an instance of ApiKeysListResponse from a JSON string
api_keys_list_response_instance = ApiKeysListResponse.from_json(json)
# print the JSON string representation of the object
print(ApiKeysListResponse.to_json())

# convert the object into a dict
api_keys_list_response_dict = api_keys_list_response_instance.to_dict()
# create an instance of ApiKeysListResponse from a dict
api_keys_list_response_from_dict = ApiKeysListResponse.from_dict(api_keys_list_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


