# SipGatewayConfigResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | [optional] 

## Example

```python
from sevensilikon.models.sip_gateway_config_response import SipGatewayConfigResponse

# TODO update the JSON string below
json = "{}"
# create an instance of SipGatewayConfigResponse from a JSON string
sip_gateway_config_response_instance = SipGatewayConfigResponse.from_json(json)
# print the JSON string representation of the object
print(SipGatewayConfigResponse.to_json())

# convert the object into a dict
sip_gateway_config_response_dict = sip_gateway_config_response_instance.to_dict()
# create an instance of SipGatewayConfigResponse from a dict
sip_gateway_config_response_from_dict = SipGatewayConfigResponse.from_dict(sip_gateway_config_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


