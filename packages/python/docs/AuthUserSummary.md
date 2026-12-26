# AuthUserSummary


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**user_id** | **str** |  | [optional] 
**tenant_id** | **str** |  | [optional] 
**email** | **str** |  | [optional] 
**name** | **str** |  | [optional] 
**role** | **str** |  | [optional] 
**tenant_name** | **str** |  | [optional] 

## Example

```python
from sevensilikon.models.auth_user_summary import AuthUserSummary

# TODO update the JSON string below
json = "{}"
# create an instance of AuthUserSummary from a JSON string
auth_user_summary_instance = AuthUserSummary.from_json(json)
# print the JSON string representation of the object
print(AuthUserSummary.to_json())

# convert the object into a dict
auth_user_summary_dict = auth_user_summary_instance.to_dict()
# create an instance of AuthUserSummary from a dict
auth_user_summary_from_dict = AuthUserSummary.from_dict(auth_user_summary_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


