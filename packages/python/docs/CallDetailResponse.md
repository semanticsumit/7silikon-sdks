# CallDetailResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**call** | [**CallDetail**](CallDetail.md) |  | 

## Example

```python
from sevensilikon.models.call_detail_response import CallDetailResponse

# TODO update the JSON string below
json = "{}"
# create an instance of CallDetailResponse from a JSON string
call_detail_response_instance = CallDetailResponse.from_json(json)
# print the JSON string representation of the object
print(CallDetailResponse.to_json())

# convert the object into a dict
call_detail_response_dict = call_detail_response_instance.to_dict()
# create an instance of CallDetailResponse from a dict
call_detail_response_from_dict = CallDetailResponse.from_dict(call_detail_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


