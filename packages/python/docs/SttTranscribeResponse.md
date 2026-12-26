# SttTranscribeResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**model** | **str** |  | 
**language** | **str** |  | 
**result** | **Dict[str, object]** |  | 

## Example

```python
from sevensilikon.models.stt_transcribe_response import SttTranscribeResponse

# TODO update the JSON string below
json = "{}"
# create an instance of SttTranscribeResponse from a JSON string
stt_transcribe_response_instance = SttTranscribeResponse.from_json(json)
# print the JSON string representation of the object
print(SttTranscribeResponse.to_json())

# convert the object into a dict
stt_transcribe_response_dict = stt_transcribe_response_instance.to_dict()
# create an instance of SttTranscribeResponse from a dict
stt_transcribe_response_from_dict = SttTranscribeResponse.from_dict(stt_transcribe_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


