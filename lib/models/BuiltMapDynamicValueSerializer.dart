import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';

class BuiltMapDynamicValueSerializer
    implements StructuredSerializer<BuiltMap<String, dynamic>> {
  @override
  final Iterable<Type> types = const [BuiltMap, BuiltMap<String, dynamic>];
  @override
  final String wireName = 'BuiltMap<String, dynamic>';

  @override
  BuiltMap<String, dynamic> deserialize(
      Serializers serializers,
      Iterable<Object?> serialized, {
        FullType specifiedType = FullType.unspecified,
      }) {
    final Map<String, dynamic> map = {};
    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current as String;
      iterator.moveNext();
      final value = iterator.current;
      map[key] = value;
    }
    return BuiltMap<String, dynamic>.of(map);
  }

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      BuiltMap<String, dynamic> builtMap, {
        FullType specifiedType = FullType.unspecified,
      }) {
    final result = <Object?>[];
    builtMap.forEach((key, value) {
      result..add(key)..add(value);
    });
    return result;
  }
}
