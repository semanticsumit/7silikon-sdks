# CallSummary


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

## Example

```python
from sevensilikon.models.call_summary import CallSummary

# TODO update the JSON string below
json = "{}"
# create an instance of CallSummary from a JSON string
call_summary_instance = CallSummary.from_json(json)
# print the JSON string representation of the object
print(CallSummary.to_json())

# convert the object into a dict
call_summary_dict = call_summary_instance.to_dict()
# create an instance of CallSummary from a dict
call_summary_from_dict = CallSummary.from_dict(call_summary_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


