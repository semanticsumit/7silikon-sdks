# OutboundCallRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**to** | **str** |  | 
**from_did** | **str** |  | [optional] 
**agent_id** | **str** |  | 
**customer_name** | **str** |  | [optional] 
**preferred_language** | **str** |  | [optional] 
**custom_vars** | **Dict[str, object]** |  | [optional] 

## Example

```python
from sevensilikon.models.outbound_call_request import OutboundCallRequest

# TODO update the JSON string below
json = "{}"
# create an instance of OutboundCallRequest from a JSON string
outbound_call_request_instance = OutboundCallRequest.from_json(json)
# print the JSON string representation of the object
print(OutboundCallRequest.to_json())

# convert the object into a dict
outbound_call_request_dict = outbound_call_request_instance.to_dict()
# create an instance of OutboundCallRequest from a dict
outbound_call_request_from_dict = OutboundCallRequest.from_dict(outbound_call_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


