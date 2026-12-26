# WebRtcSessionsListResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**agent_id** | **str** |  | 
**sessions** | [**List[WebRtcSessionSummary]**](WebRtcSessionSummary.md) |  | 

## Example

```python
from sevensilikon.models.web_rtc_sessions_list_response import WebRtcSessionsListResponse

# TODO update the JSON string below
json = "{}"
# create an instance of WebRtcSessionsListResponse from a JSON string
web_rtc_sessions_list_response_instance = WebRtcSessionsListResponse.from_json(json)
# print the JSON string representation of the object
print(WebRtcSessionsListResponse.to_json())

# convert the object into a dict
web_rtc_sessions_list_response_dict = web_rtc_sessions_list_response_instance.to_dict()
# create an instance of WebRtcSessionsListResponse from a dict
web_rtc_sessions_list_response_from_dict = WebRtcSessionsListResponse.from_dict(web_rtc_sessions_list_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


