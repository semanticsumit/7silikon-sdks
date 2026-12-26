# WebRtcSessionRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**user_id** | **str** |  | [optional] 
**user_name** | **str** |  | [optional] 
**language** | **str** |  | [optional] 
**max_session_seconds** | **int** |  | [optional] 
**custom_vars** | **Dict[str, object]** |  | [optional] 

## Example

```python
from sevensilikon.models.web_rtc_session_request import WebRtcSessionRequest

# TODO update the JSON string below
json = "{}"
# create an instance of WebRtcSessionRequest from a JSON string
web_rtc_session_request_instance = WebRtcSessionRequest.from_json(json)
# print the JSON string representation of the object
print(WebRtcSessionRequest.to_json())

# convert the object into a dict
web_rtc_session_request_dict = web_rtc_session_request_instance.to_dict()
# create an instance of WebRtcSessionRequest from a dict
web_rtc_session_request_from_dict = WebRtcSessionRequest.from_dict(web_rtc_session_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


