/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yugmora_client/src/protocol/app_role.dart' as _i1dqz94b;
import 'api_exception.dart' as _iozummgq;
import 'app_role.dart' as _iiuiw5y4;
import 'credibility_label.dart' as _ikmt34nj;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'place.dart' as _isaqapjx;
import 'place_page.dart' as _im2g8iby;
import 'story.dart' as _ixuwv6na;
import 'story_category.dart' as _igjb5au9;
import 'story_page.dart' as _iwi8z86p;
import 'user_profile_response.dart' as _id08z5nt;
import 'user_role.dart' as _ir0y0iu6;
import 'yugmora_user_profile.dart' as _ifleogx1;
export 'api_exception.dart';
export 'app_role.dart';
export 'credibility_label.dart';
export 'greetings/greeting.dart';
export 'place.dart';
export 'place_page.dart';
export 'story.dart';
export 'story_category.dart';
export 'story_page.dart';
export 'user_profile_response.dart';
export 'user_role.dart';
export 'yugmora_user_profile.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iozummgq.ApiException>,
          _isc.getType<_iiuiw5y4.AppRole>,
          _isc.getType<_ikmt34nj.CredibilityLabel>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_isaqapjx.Place>,
          _isc.getType<_im2g8iby.PlacePage>,
          _isc.getType<_ixuwv6na.Story>,
          _isc.getType<_igjb5au9.StoryCategory>,
          _isc.getType<_iwi8z86p.StoryPage>,
          _isc.getType<_id08z5nt.UserProfileResponse>,
          _isc.getType<_ir0y0iu6.UserRole>,
          _isc.getType<_ifleogx1.YugmoraUserProfile>,
          _isc.getType<_iozummgq.ApiException?>,
          _isc.getType<_iiuiw5y4.AppRole?>,
          _isc.getType<_ikmt34nj.CredibilityLabel?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_isaqapjx.Place?>,
          _isc.getType<_im2g8iby.PlacePage?>,
          _isc.getType<_ixuwv6na.Story?>,
          _isc.getType<_igjb5au9.StoryCategory?>,
          _isc.getType<_iwi8z86p.StoryPage?>,
          _isc.getType<_id08z5nt.UserProfileResponse?>,
          _isc.getType<_ir0y0iu6.UserRole?>,
          _isc.getType<_ifleogx1.YugmoraUserProfile?>,
          _isc.getType<List<_isaqapjx.Place>>,
          _isc.getType<List<_ixuwv6na.Story>>,
          _isc.getType<List<_iiuiw5y4.AppRole>>,
          _isc.getType<List<_i1dqz94b.AppRole>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ApiException',
          'AppRole',
          'CredibilityLabel',
          'Greeting',
          'Place',
          'PlacePage',
          'Story',
          'StoryCategory',
          'StoryPage',
          'UserProfileResponse',
          'UserRole',
          'YugmoraUserProfile',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iozummgq.ApiException) {
      return _iozummgq.ApiException.fromJson(data) as T;
    }
    if (t == _iiuiw5y4.AppRole) {
      return _iiuiw5y4.AppRole.fromJson(data) as T;
    }
    if (t == _ikmt34nj.CredibilityLabel) {
      return _ikmt34nj.CredibilityLabel.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isaqapjx.Place) {
      return _isaqapjx.Place.fromJson(data) as T;
    }
    if (t == _im2g8iby.PlacePage) {
      return _im2g8iby.PlacePage.fromJson(data) as T;
    }
    if (t == _ixuwv6na.Story) {
      return _ixuwv6na.Story.fromJson(data) as T;
    }
    if (t == _igjb5au9.StoryCategory) {
      return _igjb5au9.StoryCategory.fromJson(data) as T;
    }
    if (t == _iwi8z86p.StoryPage) {
      return _iwi8z86p.StoryPage.fromJson(data) as T;
    }
    if (t == _id08z5nt.UserProfileResponse) {
      return _id08z5nt.UserProfileResponse.fromJson(data) as T;
    }
    if (t == _ir0y0iu6.UserRole) {
      return _ir0y0iu6.UserRole.fromJson(data) as T;
    }
    if (t == _ifleogx1.YugmoraUserProfile) {
      return _ifleogx1.YugmoraUserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_iozummgq.ApiException?>()) {
      return (data != null ? _iozummgq.ApiException.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiuiw5y4.AppRole?>()) {
      return (data != null ? _iiuiw5y4.AppRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikmt34nj.CredibilityLabel?>()) {
      return (data != null ? _ikmt34nj.CredibilityLabel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_im2g8iby.PlacePage?>()) {
      return (data != null ? _im2g8iby.PlacePage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixuwv6na.Story?>()) {
      return (data != null ? _ixuwv6na.Story.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igjb5au9.StoryCategory?>()) {
      return (data != null ? _igjb5au9.StoryCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwi8z86p.StoryPage?>()) {
      return (data != null ? _iwi8z86p.StoryPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_id08z5nt.UserProfileResponse?>()) {
      return (data != null
              ? _id08z5nt.UserProfileResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ir0y0iu6.UserRole?>()) {
      return (data != null ? _ir0y0iu6.UserRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifleogx1.YugmoraUserProfile?>()) {
      return (data != null ? _ifleogx1.YugmoraUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == List<_isaqapjx.Place>) {
      return (data as List).map((e) => deserialize<_isaqapjx.Place>(e)).toList()
          as T;
    }
    if (t == List<_ixuwv6na.Story>) {
      return (data as List).map((e) => deserialize<_ixuwv6na.Story>(e)).toList()
          as T;
    }
    if (t == List<_iiuiw5y4.AppRole>) {
      return (data as List)
              .map((e) => deserialize<_iiuiw5y4.AppRole>(e))
              .toList()
          as T;
    }
    if (t == List<_i1dqz94b.AppRole>) {
      return (data as List)
              .map((e) => deserialize<_i1dqz94b.AppRole>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iozummgq.ApiException => 'ApiException',
      _iiuiw5y4.AppRole => 'AppRole',
      _ikmt34nj.CredibilityLabel => 'CredibilityLabel',
      _izw8z7ou.Greeting => 'Greeting',
      _isaqapjx.Place => 'Place',
      _im2g8iby.PlacePage => 'PlacePage',
      _ixuwv6na.Story => 'Story',
      _igjb5au9.StoryCategory => 'StoryCategory',
      _iwi8z86p.StoryPage => 'StoryPage',
      _id08z5nt.UserProfileResponse => 'UserProfileResponse',
      _ir0y0iu6.UserRole => 'UserRole',
      _ifleogx1.YugmoraUserProfile => 'YugmoraUserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('yugmora.', '');
    }

    switch (data) {
      case _iozummgq.ApiException():
        return 'ApiException';
      case _iiuiw5y4.AppRole():
        return 'AppRole';
      case _ikmt34nj.CredibilityLabel():
        return 'CredibilityLabel';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _isaqapjx.Place():
        return 'Place';
      case _im2g8iby.PlacePage():
        return 'PlacePage';
      case _ixuwv6na.Story():
        return 'Story';
      case _igjb5au9.StoryCategory():
        return 'StoryCategory';
      case _iwi8z86p.StoryPage():
        return 'StoryPage';
      case _id08z5nt.UserProfileResponse():
        return 'UserProfileResponse';
      case _ir0y0iu6.UserRole():
        return 'UserRole';
      case _ifleogx1.YugmoraUserProfile():
        return 'YugmoraUserProfile';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ApiException') {
      return deserialize<_iozummgq.ApiException>(data['data']);
    }
    if (dataClassName == 'AppRole') {
      return deserialize<_iiuiw5y4.AppRole>(data['data']);
    }
    if (dataClassName == 'CredibilityLabel') {
      return deserialize<_ikmt34nj.CredibilityLabel>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Place') {
      return deserialize<_isaqapjx.Place>(data['data']);
    }
    if (dataClassName == 'PlacePage') {
      return deserialize<_im2g8iby.PlacePage>(data['data']);
    }
    if (dataClassName == 'Story') {
      return deserialize<_ixuwv6na.Story>(data['data']);
    }
    if (dataClassName == 'StoryCategory') {
      return deserialize<_igjb5au9.StoryCategory>(data['data']);
    }
    if (dataClassName == 'StoryPage') {
      return deserialize<_iwi8z86p.StoryPage>(data['data']);
    }
    if (dataClassName == 'UserProfileResponse') {
      return deserialize<_id08z5nt.UserProfileResponse>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_ir0y0iu6.UserRole>(data['data']);
    }
    if (dataClassName == 'YugmoraUserProfile') {
      return deserialize<_ifleogx1.YugmoraUserProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('yugmora', this);
    _iacc.Protocol().registerHostProtocol('yugmora', this);
  }

  @override
  String getModuleName() => 'yugmora';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
