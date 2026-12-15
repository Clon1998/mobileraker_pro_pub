/*
 * Copyright (c) 2024-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'package:common/data/identifiable_dto_mixin.dart';
import 'package:common/data/serializable_to_json_mixin.dart';

mixin SpoolmanDtoMixin implements SerializableToJsonMixin {}
mixin SpoolmanIdentifiableDtoMixin implements SpoolmanDtoMixin, IdentifiableMixin {}

/// An update (PATCH) sent to Spoolman. Spoolman applies only the fields in the body: a field left out keeps its
/// value, a field sent as null is cleared. The update DTOs leave out null fields, [cleared] names the JSON keys
/// that are sent as null instead.
mixin SpoolmanUpdateDtoMixin implements SpoolmanIdentifiableDtoMixin {
  Set<String> get cleared;

  /// The body of the PATCH request: the set fields plus the [cleared] ones as null.
  Map<String, dynamic> toPatchJson() => {...toJson(), for (final key in cleared) key: null};
}
