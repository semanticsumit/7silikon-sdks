# CallDetail


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**call_id** | **str** |  | 
**room_name** | **str** |  | 
**direction** | **str** |  | 
**from_did** | **str** |  | [optional] 
**to** | **str** |  | [optional] 
**customer_name** | **str** |  | [optional] 
**agent_id** | **str** |  | [optional] 
**agent_name** | **str** |  | [optional] 
**status** | **str** |  | 
**duration_seconds** | **int** |  | 
**sentiment** | **str** |  | [optional] 
**started_at** | **datetime** |  | [optional] 
**ended_at** | **datetime** |  | [optional] 
**transcript** | **Dict[str, object]** |  | [optional] 
**recording_url** | **str** |  | [optional] 
**extracted_variables** | **Dict[str, object]** |  | [optional] 

## Example

```python
from sevensilikon.models.call_detail import CallDetail

# TODO update the JSON string below
json = "{}"
# create an instance of CallDetail from a JSON string
call_detail_instance = CallDetail.from_json(json)
# print the JSON string representation of the object
print(CallDetail.to_json())

# convert the object into a dict
call_detail_dict = call_detail_instance.to_dict()
# create an instance of CallDetail from a dict
call_detail_from_dict = CallDetail.from_dict(call_detail_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


