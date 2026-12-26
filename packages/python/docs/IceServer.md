# IceServer


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**urls** | **List[str]** |  | 
**username** | **str** |  | [optional] 
**credential** | **str** |  | [optional] 

## Example

```python
from sevensilikon.models.ice_server import IceServer

# TODO update the JSON string below
json = "{}"
# create an instance of IceServer from a JSON string
ice_server_instance = IceServer.from_json(json)
# print the JSON string representation of the object
print(IceServer.to_json())

# convert the object into a dict
ice_server_dict = ice_server_instance.to_dict()
# create an instance of IceServer from a dict
ice_server_from_dict = IceServer.from_dict(ice_server_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


