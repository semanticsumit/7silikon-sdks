# WebRtcSessionSummary


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**session_id** | **str** |  | 
**room_name** | **str** |  | 
**user_id** | **str** |  | 
**user_name** | **str** |  | [optional] 
**status** | **str** |  | 
**duration_seconds** | **int** |  | 
**summary** | **str** |  | [optional] 
**sentiment** | **str** |  | [optional] 
**started_at** | **datetime** |  | [optional] 
**ended_at** | **datetime** |  | [optional] 

## Example

```python
from sevensilikon.models.web_rtc_session_summary import WebRtcSessionSummary

# TODO update the JSON string below
json = "{}"
# create an instance of WebRtcSessionSummary from a JSON string
web_rtc_session_summary_instance = WebRtcSessionSummary.from_json(json)
# print the JSON string representation of the object
print(WebRtcSessionSummary.to_json())

# convert the object into a dict
web_rtc_session_summary_dict = web_rtc_session_summary_instance.to_dict()
# create an instance of WebRtcSessionSummary from a dict
web_rtc_session_summary_from_dict = WebRtcSessionSummary.from_dict(web_rtc_session_summary_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


