# AgentSummary


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** |  | 
**name** | **str** |  | 
**role** | **str** |  | [optional] 
**language** | **str** |  | 
**direction** | **str** |  | 
**status** | **str** |  | 

## Example

```python
from sevensilikon.models.agent_summary import AgentSummary

# TODO update the JSON string below
json = "{}"
# create an instance of AgentSummary from a JSON string
agent_summary_instance = AgentSummary.from_json(json)
# print the JSON string representation of the object
print(AgentSummary.to_json())

# convert the object into a dict
agent_summary_dict = agent_summary_instance.to_dict()
# create an instance of AgentSummary from a dict
agent_summary_from_dict = AgentSummary.from_dict(agent_summary_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


