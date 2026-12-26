# CallsListResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**calls** | [**List[CallSummary]**](CallSummary.md) |  | 

## Example

```python
from sevensilikon.models.calls_list_response import CallsListResponse

# TODO update the JSON string below
json = "{}"
# create an instance of CallsListResponse from a JSON string
calls_list_response_instance = CallsListResponse.from_json(json)
# print the JSON string representation of the object
print(CallsListResponse.to_json())

# convert the object into a dict
calls_list_response_dict = calls_list_response_instance.to_dict()
# create an instance of CallsListResponse from a dict
calls_list_response_from_dict = CallsListResponse.from_dict(calls_list_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


