# WebRtcSessionResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**session_id** | **str** |  | 
**room_name** | **str** |  | 
**token** | **str** |  | 
**server_url** | **str** |  | 
**expires_in_seconds** | **int** |  | 
**max_session_seconds** | **int** |  | 
**ice_servers** | [**List[IceServer]**](IceServer.md) |  | [optional] 
**widget_config** | **Dict[str, object]** |  | [optional] 

## Example

```python
from sevensilikon.models.web_rtc_session_response import WebRtcSessionResponse

# TODO update the JSON string below
json = "{}"
# create an instance of WebRtcSessionResponse from a JSON string
web_rtc_session_response_instance = WebRtcSessionResponse.from_json(json)
# print the JSON string representation of the object
print(WebRtcSessionResponse.to_json())

# convert the object into a dict
web_rtc_session_response_dict = web_rtc_session_response_instance.to_dict()
# create an instance of WebRtcSessionResponse from a dict
web_rtc_session_response_from_dict = WebRtcSessionResponse.from_dict(web_rtc_session_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


