//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

library openapi.api;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'api_client.dart';
part 'api_helper.dart';
part 'api_exception.dart';
part 'auth/authentication.dart';
part 'auth/api_key_auth.dart';
part 'auth/oauth.dart';
part 'auth/http_basic_auth.dart';
part 'auth/http_bearer_auth.dart';

part 'api/api_keys_api.dart';
part 'api/agents_api.dart';
part 'api/auth_api.dart';
part 'api/sip_gateway_api.dart';
part 'api/stt_swarna_api.dart';
part 'api/tts_kuhu_api.dart';
part 'api/voice_calls_api.dart';

part 'model/agent_summary.dart';
part 'model/agents_list_response.dart';
part 'model/api_key_summary.dart';
part 'model/api_keys_list_response.dart';
part 'model/auth_token_response.dart';
part 'model/auth_user_summary.dart';
part 'model/call_detail.dart';
part 'model/call_detail_response.dart';
part 'model/call_summary.dart';
part 'model/calls_list_response.dart';
part 'model/create_api_key_request.dart';
part 'model/create_api_key_response.dart';
part 'model/error_detail.dart';
part 'model/error_response.dart';
part 'model/ice_server.dart';
part 'model/login_request.dart';
part 'model/me_response.dart';
part 'model/me_user.dart';
part 'model/outbound_call_request.dart';
part 'model/outbound_call_response.dart';
part 'model/public_web_rtc_session_request.dart';
part 'model/refresh_token_request.dart';
part 'model/register_request.dart';
part 'model/revoke_api_key_response.dart';
part 'model/sip_gateway_config_response.dart';
part 'model/sip_gateway_numbers_response.dart';
part 'model/stt_stream_response.dart';
part 'model/stt_transcribe_response.dart';
part 'model/tts_stream_request.dart';
part 'model/tts_voice.dart';
part 'model/tts_voices_response.dart';
part 'model/wallet_summary.dart';
part 'model/web_rtc_session_request.dart';
part 'model/web_rtc_session_response.dart';
part 'model/web_rtc_session_summary.dart';
part 'model/web_rtc_sessions_list_response.dart';


/// An [ApiClient] instance that uses the default values obtained from
/// the OpenAPI specification file.
var defaultApiClient = ApiClient();

const _delimiters = {'csv': ',', 'ssv': ' ', 'tsv': '\t', 'pipes': '|'};
const _dateEpochMarker = 'epoch';
const _deepEquality = DeepCollectionEquality();
final _dateFormatter = DateFormat('yyyy-MM-dd');
final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

bool _isEpochMarker(String? pattern) => pattern == _dateEpochMarker || pattern == '/$_dateEpochMarker/';
