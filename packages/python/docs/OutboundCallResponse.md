# OutboundCallResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**call_id** | **str** |  | 
**room_name** | **str** |  | 
**from_did** | **str** |  | 
**to** | **str** |  | 
**agent_id** | **str** |  | 
**status** | **str** |  | 

## Example

```python
from sevensilikon.models.outbound_call_response import OutboundCallResponse

# TODO update the JSON string below
json = "{}"
# create an instance of OutboundCallResponse from a JSON string
outbound_call_response_instance = OutboundCallResponse.from_json(json)
# print the JSON string representation of the object
print(OutboundCallResponse.to_json())

# convert the object into a dict
outbound_call_response_dict = outbound_call_response_instance.to_dict()
# create an instance of OutboundCallResponse from a dict
outbound_call_response_from_dict = OutboundCallResponse.from_dict(outbound_call_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


