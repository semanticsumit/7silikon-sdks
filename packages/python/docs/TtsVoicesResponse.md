# TtsVoicesResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**voices** | [**List[TtsVoice]**](TtsVoice.md) |  | 

## Example

```python
from sevensilikon.models.tts_voices_response import TtsVoicesResponse

# TODO update the JSON string below
json = "{}"
# create an instance of TtsVoicesResponse from a JSON string
tts_voices_response_instance = TtsVoicesResponse.from_json(json)
# print the JSON string representation of the object
print(TtsVoicesResponse.to_json())

# convert the object into a dict
tts_voices_response_dict = tts_voices_response_instance.to_dict()
# create an instance of TtsVoicesResponse from a dict
tts_voices_response_from_dict = TtsVoicesResponse.from_dict(tts_voices_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


