# sevensilikon.SIPGatewayApi

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_sip_gateway_config**](SIPGatewayApi.md#get_sip_gateway_config) | **GET** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key)
[**list_sip_gateway_numbers**](SIPGatewayApi.md#list_sip_gateway_numbers) | **GET** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway


# **get_sip_gateway_config**
> SipGatewayConfigResponse get_sip_gateway_config()

Fetch 7 Silikon managed SIP gateway configuration (masked key)

### Example

* Api Key Authentication (SipApiKey):
* Api Key Authentication (SipAccountId):

```python
import sevensilikon
from sevensilikon.models.sip_gateway_config_response import SipGatewayConfigResponse
from sevensilikon.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.7silikon.com
# See configuration.py for a list of all supported configuration parameters.
configuration = sevensilikon.Configuration(
    host = "https://api.7silikon.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: SipApiKey
configuration.api_key['SipApiKey'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['SipApiKey'] = 'Bearer'

# Configure API key authorization: SipAccountId
configuration.api_key['SipAccountId'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['SipAccountId'] = 'Bearer'

# Enter a context with an instance of the API client
with sevensilikon.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = sevensilikon.SIPGatewayApi(api_client)

    try:
        # Fetch 7 Silikon managed SIP gateway configuration (masked key)
        api_response = api_instance.get_sip_gateway_config()
        print("The response of SIPGatewayApi->get_sip_gateway_config:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling SIPGatewayApi->get_sip_gateway_config: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**SipGatewayConfigResponse**](SipGatewayConfigResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Gateway config |  -  |
**401** | Invalid SIP credentials |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_sip_gateway_numbers**
> SipGatewayNumbersResponse list_sip_gateway_numbers()

List DID phone numbers on authenticated SIP gateway

### Example

* Api Key Authentication (SipApiKey):
* Api Key Authentication (SipAccountId):

```python
import sevensilikon
from sevensilikon.models.sip_gateway_numbers_response import SipGatewayNumbersResponse
from sevensilikon.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.7silikon.com
# See configuration.py for a list of all supported configuration parameters.
configuration = sevensilikon.Configuration(
    host = "https://api.7silikon.com"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: SipApiKey
configuration.api_key['SipApiKey'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['SipApiKey'] = 'Bearer'

# Configure API key authorization: SipAccountId
configuration.api_key['SipAccountId'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['SipAccountId'] = 'Bearer'

# Enter a context with an instance of the API client
with sevensilikon.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = sevensilikon.SIPGatewayApi(api_client)

    try:
        # List DID phone numbers on authenticated SIP gateway
        api_response = api_instance.list_sip_gateway_numbers()
        print("The response of SIPGatewayApi->list_sip_gateway_numbers:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling SIPGatewayApi->list_sip_gateway_numbers: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**SipGatewayNumbersResponse**](SipGatewayNumbersResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | DID inventory |  -  |
**401** | Invalid SIP credentials |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

