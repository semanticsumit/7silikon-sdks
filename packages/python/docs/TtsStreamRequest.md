# TtsStreamRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**text** | **str** |  | 
**language** | **str** |  | [optional] 
**voice** | **str** |  | [optional] 
**format** | **str** |  | [optional] [default to 'wav']

## Example

```python
from sevensilikon.models.tts_stream_request import TtsStreamRequest

# TODO update the JSON string below
json = "{}"
# create an instance of TtsStreamRequest from a JSON string
tts_stream_request_instance = TtsStreamRequest.from_json(json)
# print the JSON string representation of the object
print(TtsStreamRequest.to_json())

# convert the object into a dict
tts_stream_request_dict = tts_stream_request_instance.to_dict()
# create an instance of TtsStreamRequest from a dict
tts_stream_request_from_dict = TtsStreamRequest.from_dict(tts_stream_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


