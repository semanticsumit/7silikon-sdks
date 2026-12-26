# SipGatewayNumbersResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | [optional] 
**numbers** | **List[Dict[str, object]]** |  | [optional] 

## Example

```python
from sevensilikon.models.sip_gateway_numbers_response import SipGatewayNumbersResponse

# TODO update the JSON string below
json = "{}"
# create an instance of SipGatewayNumbersResponse from a JSON string
sip_gateway_numbers_response_instance = SipGatewayNumbersResponse.from_json(json)
# print the JSON string representation of the object
print(SipGatewayNumbersResponse.to_json())

# convert the object into a dict
sip_gateway_numbers_response_dict = sip_gateway_numbers_response_instance.to_dict()
# create an instance of SipGatewayNumbersResponse from a dict
sip_gateway_numbers_response_from_dict = SipGatewayNumbersResponse.from_dict(sip_gateway_numbers_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


