# PublicWebRtcSessionRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**user_id** | **str** |  | [optional] 
**user_name** | **str** |  | [optional] 
**language** | **str** |  | [optional] 
**custom_vars** | **Dict[str, object]** |  | [optional] 

## Example

```python
from sevensilikon.models.public_web_rtc_session_request import PublicWebRtcSessionRequest

# TODO update the JSON string below
json = "{}"
# create an instance of PublicWebRtcSessionRequest from a JSON string
public_web_rtc_session_request_instance = PublicWebRtcSessionRequest.from_json(json)
# print the JSON string representation of the object
print(PublicWebRtcSessionRequest.to_json())

# convert the object into a dict
public_web_rtc_session_request_dict = public_web_rtc_session_request_instance.to_dict()
# create an instance of PublicWebRtcSessionRequest from a dict
public_web_rtc_session_request_from_dict = PublicWebRtcSessionRequest.from_dict(public_web_rtc_session_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


