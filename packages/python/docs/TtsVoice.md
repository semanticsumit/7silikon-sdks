# TtsVoice


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** |  | 
**name** | **str** |  | 
**gender** | **str** |  | 
**language** | **str** |  | 
**model** | **str** |  | 
**builtin** | **bool** |  | 
**preview_url** | **str** |  | [optional] 

## Example

```python
from sevensilikon.models.tts_voice import TtsVoice

# TODO update the JSON string below
json = "{}"
# create an instance of TtsVoice from a JSON string
tts_voice_instance = TtsVoice.from_json(json)
# print the JSON string representation of the object
print(TtsVoice.to_json())

# convert the object into a dict
tts_voice_dict = tts_voice_instance.to_dict()
# create an instance of TtsVoice from a dict
tts_voice_from_dict = TtsVoice.from_dict(tts_voice_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


