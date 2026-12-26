# SttStreamResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**ws_url** | **str** |  | 
**protocol** | **str** |  | 
**recommended_chunk_ms** | **int** |  | 
**encoding** | **str** |  | 

## Example

```python
from sevensilikon.models.stt_stream_response import SttStreamResponse

# TODO update the JSON string below
json = "{}"
# create an instance of SttStreamResponse from a JSON string
stt_stream_response_instance = SttStreamResponse.from_json(json)
# print the JSON string representation of the object
print(SttStreamResponse.to_json())

# convert the object into a dict
stt_stream_response_dict = stt_stream_response_instance.to_dict()
# create an instance of SttStreamResponse from a dict
stt_stream_response_from_dict = SttStreamResponse.from_dict(stt_stream_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


