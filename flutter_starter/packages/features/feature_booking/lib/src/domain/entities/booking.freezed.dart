// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingAddonOption {

 int get amenityId; String get name; String? get category; double? get addonPricePerHour; bool get isComplimentary;
/// Create a copy of BookingAddonOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingAddonOptionCopyWith<BookingAddonOption> get copyWith => _$BookingAddonOptionCopyWithImpl<BookingAddonOption>(this as BookingAddonOption, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingAddonOption&&(identical(other.amenityId, amenityId) || other.amenityId == amenityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.addonPricePerHour, addonPricePerHour) || other.addonPricePerHour == addonPricePerHour)&&(identical(other.isComplimentary, isComplimentary) || other.isComplimentary == isComplimentary));
}


@override
int get hashCode => Object.hash(runtimeType,amenityId,name,category,addonPricePerHour,isComplimentary);

@override
String toString() {
  return 'BookingAddonOption(amenityId: $amenityId, name: $name, category: $category, addonPricePerHour: $addonPricePerHour, isComplimentary: $isComplimentary)';
}


}

/// @nodoc
abstract mixin class $BookingAddonOptionCopyWith<$Res>  {
  factory $BookingAddonOptionCopyWith(BookingAddonOption value, $Res Function(BookingAddonOption) _then) = _$BookingAddonOptionCopyWithImpl;
@useResult
$Res call({
 int amenityId, String name, String? category, double? addonPricePerHour, bool isComplimentary
});




}
/// @nodoc
class _$BookingAddonOptionCopyWithImpl<$Res>
    implements $BookingAddonOptionCopyWith<$Res> {
  _$BookingAddonOptionCopyWithImpl(this._self, this._then);

  final BookingAddonOption _self;
  final $Res Function(BookingAddonOption) _then;

/// Create a copy of BookingAddonOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amenityId = null,Object? name = null,Object? category = freezed,Object? addonPricePerHour = freezed,Object? isComplimentary = null,}) {
  return _then(_self.copyWith(
amenityId: null == amenityId ? _self.amenityId : amenityId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,addonPricePerHour: freezed == addonPricePerHour ? _self.addonPricePerHour : addonPricePerHour // ignore: cast_nullable_to_non_nullable
as double?,isComplimentary: null == isComplimentary ? _self.isComplimentary : isComplimentary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingAddonOption].
extension BookingAddonOptionPatterns on BookingAddonOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingAddonOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingAddonOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingAddonOption value)  $default,){
final _that = this;
switch (_that) {
case _BookingAddonOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingAddonOption value)?  $default,){
final _that = this;
switch (_that) {
case _BookingAddonOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amenityId,  String name,  String? category,  double? addonPricePerHour,  bool isComplimentary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingAddonOption() when $default != null:
return $default(_that.amenityId,_that.name,_that.category,_that.addonPricePerHour,_that.isComplimentary);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amenityId,  String name,  String? category,  double? addonPricePerHour,  bool isComplimentary)  $default,) {final _that = this;
switch (_that) {
case _BookingAddonOption():
return $default(_that.amenityId,_that.name,_that.category,_that.addonPricePerHour,_that.isComplimentary);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amenityId,  String name,  String? category,  double? addonPricePerHour,  bool isComplimentary)?  $default,) {final _that = this;
switch (_that) {
case _BookingAddonOption() when $default != null:
return $default(_that.amenityId,_that.name,_that.category,_that.addonPricePerHour,_that.isComplimentary);case _:
  return null;

}
}

}

/// @nodoc


class _BookingAddonOption implements BookingAddonOption {
  const _BookingAddonOption({required this.amenityId, required this.name, this.category, this.addonPricePerHour, this.isComplimentary = true});
  

@override final  int amenityId;
@override final  String name;
@override final  String? category;
@override final  double? addonPricePerHour;
@override@JsonKey() final  bool isComplimentary;

/// Create a copy of BookingAddonOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingAddonOptionCopyWith<_BookingAddonOption> get copyWith => __$BookingAddonOptionCopyWithImpl<_BookingAddonOption>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingAddonOption&&(identical(other.amenityId, amenityId) || other.amenityId == amenityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.addonPricePerHour, addonPricePerHour) || other.addonPricePerHour == addonPricePerHour)&&(identical(other.isComplimentary, isComplimentary) || other.isComplimentary == isComplimentary));
}


@override
int get hashCode => Object.hash(runtimeType,amenityId,name,category,addonPricePerHour,isComplimentary);

@override
String toString() {
  return 'BookingAddonOption(amenityId: $amenityId, name: $name, category: $category, addonPricePerHour: $addonPricePerHour, isComplimentary: $isComplimentary)';
}


}

/// @nodoc
abstract mixin class _$BookingAddonOptionCopyWith<$Res> implements $BookingAddonOptionCopyWith<$Res> {
  factory _$BookingAddonOptionCopyWith(_BookingAddonOption value, $Res Function(_BookingAddonOption) _then) = __$BookingAddonOptionCopyWithImpl;
@override @useResult
$Res call({
 int amenityId, String name, String? category, double? addonPricePerHour, bool isComplimentary
});




}
/// @nodoc
class __$BookingAddonOptionCopyWithImpl<$Res>
    implements _$BookingAddonOptionCopyWith<$Res> {
  __$BookingAddonOptionCopyWithImpl(this._self, this._then);

  final _BookingAddonOption _self;
  final $Res Function(_BookingAddonOption) _then;

/// Create a copy of BookingAddonOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amenityId = null,Object? name = null,Object? category = freezed,Object? addonPricePerHour = freezed,Object? isComplimentary = null,}) {
  return _then(_BookingAddonOption(
amenityId: null == amenityId ? _self.amenityId : amenityId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,addonPricePerHour: freezed == addonPricePerHour ? _self.addonPricePerHour : addonPricePerHour // ignore: cast_nullable_to_non_nullable
as double?,isComplimentary: null == isComplimentary ? _self.isComplimentary : isComplimentary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$PriceAddonQuote {

 int get amenityId; String get name; double get hourlyRate; double get amount;
/// Create a copy of PriceAddonQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceAddonQuoteCopyWith<PriceAddonQuote> get copyWith => _$PriceAddonQuoteCopyWithImpl<PriceAddonQuote>(this as PriceAddonQuote, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceAddonQuote&&(identical(other.amenityId, amenityId) || other.amenityId == amenityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.hourlyRate, hourlyRate) || other.hourlyRate == hourlyRate)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,amenityId,name,hourlyRate,amount);

@override
String toString() {
  return 'PriceAddonQuote(amenityId: $amenityId, name: $name, hourlyRate: $hourlyRate, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $PriceAddonQuoteCopyWith<$Res>  {
  factory $PriceAddonQuoteCopyWith(PriceAddonQuote value, $Res Function(PriceAddonQuote) _then) = _$PriceAddonQuoteCopyWithImpl;
@useResult
$Res call({
 int amenityId, String name, double hourlyRate, double amount
});




}
/// @nodoc
class _$PriceAddonQuoteCopyWithImpl<$Res>
    implements $PriceAddonQuoteCopyWith<$Res> {
  _$PriceAddonQuoteCopyWithImpl(this._self, this._then);

  final PriceAddonQuote _self;
  final $Res Function(PriceAddonQuote) _then;

/// Create a copy of PriceAddonQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amenityId = null,Object? name = null,Object? hourlyRate = null,Object? amount = null,}) {
  return _then(_self.copyWith(
amenityId: null == amenityId ? _self.amenityId : amenityId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hourlyRate: null == hourlyRate ? _self.hourlyRate : hourlyRate // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceAddonQuote].
extension PriceAddonQuotePatterns on PriceAddonQuote {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceAddonQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceAddonQuote() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceAddonQuote value)  $default,){
final _that = this;
switch (_that) {
case _PriceAddonQuote():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceAddonQuote value)?  $default,){
final _that = this;
switch (_that) {
case _PriceAddonQuote() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amenityId,  String name,  double hourlyRate,  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceAddonQuote() when $default != null:
return $default(_that.amenityId,_that.name,_that.hourlyRate,_that.amount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amenityId,  String name,  double hourlyRate,  double amount)  $default,) {final _that = this;
switch (_that) {
case _PriceAddonQuote():
return $default(_that.amenityId,_that.name,_that.hourlyRate,_that.amount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amenityId,  String name,  double hourlyRate,  double amount)?  $default,) {final _that = this;
switch (_that) {
case _PriceAddonQuote() when $default != null:
return $default(_that.amenityId,_that.name,_that.hourlyRate,_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class _PriceAddonQuote implements PriceAddonQuote {
  const _PriceAddonQuote({required this.amenityId, required this.name, required this.hourlyRate, required this.amount});
  

@override final  int amenityId;
@override final  String name;
@override final  double hourlyRate;
@override final  double amount;

/// Create a copy of PriceAddonQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceAddonQuoteCopyWith<_PriceAddonQuote> get copyWith => __$PriceAddonQuoteCopyWithImpl<_PriceAddonQuote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceAddonQuote&&(identical(other.amenityId, amenityId) || other.amenityId == amenityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.hourlyRate, hourlyRate) || other.hourlyRate == hourlyRate)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,amenityId,name,hourlyRate,amount);

@override
String toString() {
  return 'PriceAddonQuote(amenityId: $amenityId, name: $name, hourlyRate: $hourlyRate, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$PriceAddonQuoteCopyWith<$Res> implements $PriceAddonQuoteCopyWith<$Res> {
  factory _$PriceAddonQuoteCopyWith(_PriceAddonQuote value, $Res Function(_PriceAddonQuote) _then) = __$PriceAddonQuoteCopyWithImpl;
@override @useResult
$Res call({
 int amenityId, String name, double hourlyRate, double amount
});




}
/// @nodoc
class __$PriceAddonQuoteCopyWithImpl<$Res>
    implements _$PriceAddonQuoteCopyWith<$Res> {
  __$PriceAddonQuoteCopyWithImpl(this._self, this._then);

  final _PriceAddonQuote _self;
  final $Res Function(_PriceAddonQuote) _then;

/// Create a copy of PriceAddonQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amenityId = null,Object? name = null,Object? hourlyRate = null,Object? amount = null,}) {
  return _then(_PriceAddonQuote(
amenityId: null == amenityId ? _self.amenityId : amenityId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hourlyRate: null == hourlyRate ? _self.hourlyRate : hourlyRate // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$PriceCalculation {

 int get resourceId; String get resourceName; String get resourceCode; PriceType get priceType; double get unitPrice; double get durationHours; double get baseAmount; double get surchargeAmount; double get addonAmount; List<PriceAddonQuote> get addons; double get vatPercent; double get taxAmount; double get serviceFeeAmount; double get discountAmount; double get finalPrice; String get currency;
/// Create a copy of PriceCalculation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceCalculationCopyWith<PriceCalculation> get copyWith => _$PriceCalculationCopyWithImpl<PriceCalculation>(this as PriceCalculation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceCalculation&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.resourceCode, resourceCode) || other.resourceCode == resourceCode)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.durationHours, durationHours) || other.durationHours == durationHours)&&(identical(other.baseAmount, baseAmount) || other.baseAmount == baseAmount)&&(identical(other.surchargeAmount, surchargeAmount) || other.surchargeAmount == surchargeAmount)&&(identical(other.addonAmount, addonAmount) || other.addonAmount == addonAmount)&&const DeepCollectionEquality().equals(other.addons, addons)&&(identical(other.vatPercent, vatPercent) || other.vatPercent == vatPercent)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.serviceFeeAmount, serviceFeeAmount) || other.serviceFeeAmount == serviceFeeAmount)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.currency, currency) || other.currency == currency));
}


@override
int get hashCode => Object.hash(runtimeType,resourceId,resourceName,resourceCode,priceType,unitPrice,durationHours,baseAmount,surchargeAmount,addonAmount,const DeepCollectionEquality().hash(addons),vatPercent,taxAmount,serviceFeeAmount,discountAmount,finalPrice,currency);

@override
String toString() {
  return 'PriceCalculation(resourceId: $resourceId, resourceName: $resourceName, resourceCode: $resourceCode, priceType: $priceType, unitPrice: $unitPrice, durationHours: $durationHours, baseAmount: $baseAmount, surchargeAmount: $surchargeAmount, addonAmount: $addonAmount, addons: $addons, vatPercent: $vatPercent, taxAmount: $taxAmount, serviceFeeAmount: $serviceFeeAmount, discountAmount: $discountAmount, finalPrice: $finalPrice, currency: $currency)';
}


}

/// @nodoc
abstract mixin class $PriceCalculationCopyWith<$Res>  {
  factory $PriceCalculationCopyWith(PriceCalculation value, $Res Function(PriceCalculation) _then) = _$PriceCalculationCopyWithImpl;
@useResult
$Res call({
 int resourceId, String resourceName, String resourceCode, PriceType priceType, double unitPrice, double durationHours, double baseAmount, double surchargeAmount, double addonAmount, List<PriceAddonQuote> addons, double vatPercent, double taxAmount, double serviceFeeAmount, double discountAmount, double finalPrice, String currency
});




}
/// @nodoc
class _$PriceCalculationCopyWithImpl<$Res>
    implements $PriceCalculationCopyWith<$Res> {
  _$PriceCalculationCopyWithImpl(this._self, this._then);

  final PriceCalculation _self;
  final $Res Function(PriceCalculation) _then;

/// Create a copy of PriceCalculation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resourceId = null,Object? resourceName = null,Object? resourceCode = null,Object? priceType = null,Object? unitPrice = null,Object? durationHours = null,Object? baseAmount = null,Object? surchargeAmount = null,Object? addonAmount = null,Object? addons = null,Object? vatPercent = null,Object? taxAmount = null,Object? serviceFeeAmount = null,Object? discountAmount = null,Object? finalPrice = null,Object? currency = null,}) {
  return _then(_self.copyWith(
resourceId: null == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int,resourceName: null == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String,resourceCode: null == resourceCode ? _self.resourceCode : resourceCode // ignore: cast_nullable_to_non_nullable
as String,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,durationHours: null == durationHours ? _self.durationHours : durationHours // ignore: cast_nullable_to_non_nullable
as double,baseAmount: null == baseAmount ? _self.baseAmount : baseAmount // ignore: cast_nullable_to_non_nullable
as double,surchargeAmount: null == surchargeAmount ? _self.surchargeAmount : surchargeAmount // ignore: cast_nullable_to_non_nullable
as double,addonAmount: null == addonAmount ? _self.addonAmount : addonAmount // ignore: cast_nullable_to_non_nullable
as double,addons: null == addons ? _self.addons : addons // ignore: cast_nullable_to_non_nullable
as List<PriceAddonQuote>,vatPercent: null == vatPercent ? _self.vatPercent : vatPercent // ignore: cast_nullable_to_non_nullable
as double,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as double,serviceFeeAmount: null == serviceFeeAmount ? _self.serviceFeeAmount : serviceFeeAmount // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceCalculation].
extension PriceCalculationPatterns on PriceCalculation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceCalculation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceCalculation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceCalculation value)  $default,){
final _that = this;
switch (_that) {
case _PriceCalculation():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceCalculation value)?  $default,){
final _that = this;
switch (_that) {
case _PriceCalculation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int resourceId,  String resourceName,  String resourceCode,  PriceType priceType,  double unitPrice,  double durationHours,  double baseAmount,  double surchargeAmount,  double addonAmount,  List<PriceAddonQuote> addons,  double vatPercent,  double taxAmount,  double serviceFeeAmount,  double discountAmount,  double finalPrice,  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceCalculation() when $default != null:
return $default(_that.resourceId,_that.resourceName,_that.resourceCode,_that.priceType,_that.unitPrice,_that.durationHours,_that.baseAmount,_that.surchargeAmount,_that.addonAmount,_that.addons,_that.vatPercent,_that.taxAmount,_that.serviceFeeAmount,_that.discountAmount,_that.finalPrice,_that.currency);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int resourceId,  String resourceName,  String resourceCode,  PriceType priceType,  double unitPrice,  double durationHours,  double baseAmount,  double surchargeAmount,  double addonAmount,  List<PriceAddonQuote> addons,  double vatPercent,  double taxAmount,  double serviceFeeAmount,  double discountAmount,  double finalPrice,  String currency)  $default,) {final _that = this;
switch (_that) {
case _PriceCalculation():
return $default(_that.resourceId,_that.resourceName,_that.resourceCode,_that.priceType,_that.unitPrice,_that.durationHours,_that.baseAmount,_that.surchargeAmount,_that.addonAmount,_that.addons,_that.vatPercent,_that.taxAmount,_that.serviceFeeAmount,_that.discountAmount,_that.finalPrice,_that.currency);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int resourceId,  String resourceName,  String resourceCode,  PriceType priceType,  double unitPrice,  double durationHours,  double baseAmount,  double surchargeAmount,  double addonAmount,  List<PriceAddonQuote> addons,  double vatPercent,  double taxAmount,  double serviceFeeAmount,  double discountAmount,  double finalPrice,  String currency)?  $default,) {final _that = this;
switch (_that) {
case _PriceCalculation() when $default != null:
return $default(_that.resourceId,_that.resourceName,_that.resourceCode,_that.priceType,_that.unitPrice,_that.durationHours,_that.baseAmount,_that.surchargeAmount,_that.addonAmount,_that.addons,_that.vatPercent,_that.taxAmount,_that.serviceFeeAmount,_that.discountAmount,_that.finalPrice,_that.currency);case _:
  return null;

}
}

}

/// @nodoc


class _PriceCalculation implements PriceCalculation {
  const _PriceCalculation({required this.resourceId, required this.resourceName, required this.resourceCode, this.priceType = PriceType.hourly, this.unitPrice = 0, this.durationHours = 0, this.baseAmount = 0, this.surchargeAmount = 0, this.addonAmount = 0, final  List<PriceAddonQuote> addons = const <PriceAddonQuote>[], this.vatPercent = 0, this.taxAmount = 0, this.serviceFeeAmount = 0, this.discountAmount = 0, this.finalPrice = 0, this.currency = 'VND'}): _addons = addons;
  

@override final  int resourceId;
@override final  String resourceName;
@override final  String resourceCode;
@override@JsonKey() final  PriceType priceType;
@override@JsonKey() final  double unitPrice;
@override@JsonKey() final  double durationHours;
@override@JsonKey() final  double baseAmount;
@override@JsonKey() final  double surchargeAmount;
@override@JsonKey() final  double addonAmount;
 final  List<PriceAddonQuote> _addons;
@override@JsonKey() List<PriceAddonQuote> get addons {
  if (_addons is EqualUnmodifiableListView) return _addons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addons);
}

@override@JsonKey() final  double vatPercent;
@override@JsonKey() final  double taxAmount;
@override@JsonKey() final  double serviceFeeAmount;
@override@JsonKey() final  double discountAmount;
@override@JsonKey() final  double finalPrice;
@override@JsonKey() final  String currency;

/// Create a copy of PriceCalculation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceCalculationCopyWith<_PriceCalculation> get copyWith => __$PriceCalculationCopyWithImpl<_PriceCalculation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceCalculation&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.resourceCode, resourceCode) || other.resourceCode == resourceCode)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.durationHours, durationHours) || other.durationHours == durationHours)&&(identical(other.baseAmount, baseAmount) || other.baseAmount == baseAmount)&&(identical(other.surchargeAmount, surchargeAmount) || other.surchargeAmount == surchargeAmount)&&(identical(other.addonAmount, addonAmount) || other.addonAmount == addonAmount)&&const DeepCollectionEquality().equals(other._addons, _addons)&&(identical(other.vatPercent, vatPercent) || other.vatPercent == vatPercent)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.serviceFeeAmount, serviceFeeAmount) || other.serviceFeeAmount == serviceFeeAmount)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.currency, currency) || other.currency == currency));
}


@override
int get hashCode => Object.hash(runtimeType,resourceId,resourceName,resourceCode,priceType,unitPrice,durationHours,baseAmount,surchargeAmount,addonAmount,const DeepCollectionEquality().hash(_addons),vatPercent,taxAmount,serviceFeeAmount,discountAmount,finalPrice,currency);

@override
String toString() {
  return 'PriceCalculation(resourceId: $resourceId, resourceName: $resourceName, resourceCode: $resourceCode, priceType: $priceType, unitPrice: $unitPrice, durationHours: $durationHours, baseAmount: $baseAmount, surchargeAmount: $surchargeAmount, addonAmount: $addonAmount, addons: $addons, vatPercent: $vatPercent, taxAmount: $taxAmount, serviceFeeAmount: $serviceFeeAmount, discountAmount: $discountAmount, finalPrice: $finalPrice, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$PriceCalculationCopyWith<$Res> implements $PriceCalculationCopyWith<$Res> {
  factory _$PriceCalculationCopyWith(_PriceCalculation value, $Res Function(_PriceCalculation) _then) = __$PriceCalculationCopyWithImpl;
@override @useResult
$Res call({
 int resourceId, String resourceName, String resourceCode, PriceType priceType, double unitPrice, double durationHours, double baseAmount, double surchargeAmount, double addonAmount, List<PriceAddonQuote> addons, double vatPercent, double taxAmount, double serviceFeeAmount, double discountAmount, double finalPrice, String currency
});




}
/// @nodoc
class __$PriceCalculationCopyWithImpl<$Res>
    implements _$PriceCalculationCopyWith<$Res> {
  __$PriceCalculationCopyWithImpl(this._self, this._then);

  final _PriceCalculation _self;
  final $Res Function(_PriceCalculation) _then;

/// Create a copy of PriceCalculation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resourceId = null,Object? resourceName = null,Object? resourceCode = null,Object? priceType = null,Object? unitPrice = null,Object? durationHours = null,Object? baseAmount = null,Object? surchargeAmount = null,Object? addonAmount = null,Object? addons = null,Object? vatPercent = null,Object? taxAmount = null,Object? serviceFeeAmount = null,Object? discountAmount = null,Object? finalPrice = null,Object? currency = null,}) {
  return _then(_PriceCalculation(
resourceId: null == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int,resourceName: null == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String,resourceCode: null == resourceCode ? _self.resourceCode : resourceCode // ignore: cast_nullable_to_non_nullable
as String,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,durationHours: null == durationHours ? _self.durationHours : durationHours // ignore: cast_nullable_to_non_nullable
as double,baseAmount: null == baseAmount ? _self.baseAmount : baseAmount // ignore: cast_nullable_to_non_nullable
as double,surchargeAmount: null == surchargeAmount ? _self.surchargeAmount : surchargeAmount // ignore: cast_nullable_to_non_nullable
as double,addonAmount: null == addonAmount ? _self.addonAmount : addonAmount // ignore: cast_nullable_to_non_nullable
as double,addons: null == addons ? _self._addons : addons // ignore: cast_nullable_to_non_nullable
as List<PriceAddonQuote>,vatPercent: null == vatPercent ? _self.vatPercent : vatPercent // ignore: cast_nullable_to_non_nullable
as double,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as double,serviceFeeAmount: null == serviceFeeAmount ? _self.serviceFeeAmount : serviceFeeAmount // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HoldResourceResult {

 int? get bookingId; String? get bookingCode; int? get resourceId; String? get resourceName; int? get workspaceId; String? get workspaceName; String? get startTime; String? get endTime; String? get holdExpiresAt; String? get serverTime; int get ttlSeconds; int? get holdDurationMinutes; bool get isReused; double? get baseAmount; double? get addonAmount; double? get finalPrice; int? get remainingHoldAttempts; int? get maxHoldAttempts; int? get penaltyBlockMinutes; bool get isBookingSuspended; String? get bookingSuspendedUntil;
/// Create a copy of HoldResourceResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HoldResourceResultCopyWith<HoldResourceResult> get copyWith => _$HoldResourceResultCopyWithImpl<HoldResourceResult>(this as HoldResourceResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HoldResourceResult&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.holdExpiresAt, holdExpiresAt) || other.holdExpiresAt == holdExpiresAt)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.ttlSeconds, ttlSeconds) || other.ttlSeconds == ttlSeconds)&&(identical(other.holdDurationMinutes, holdDurationMinutes) || other.holdDurationMinutes == holdDurationMinutes)&&(identical(other.isReused, isReused) || other.isReused == isReused)&&(identical(other.baseAmount, baseAmount) || other.baseAmount == baseAmount)&&(identical(other.addonAmount, addonAmount) || other.addonAmount == addonAmount)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.remainingHoldAttempts, remainingHoldAttempts) || other.remainingHoldAttempts == remainingHoldAttempts)&&(identical(other.maxHoldAttempts, maxHoldAttempts) || other.maxHoldAttempts == maxHoldAttempts)&&(identical(other.penaltyBlockMinutes, penaltyBlockMinutes) || other.penaltyBlockMinutes == penaltyBlockMinutes)&&(identical(other.isBookingSuspended, isBookingSuspended) || other.isBookingSuspended == isBookingSuspended)&&(identical(other.bookingSuspendedUntil, bookingSuspendedUntil) || other.bookingSuspendedUntil == bookingSuspendedUntil));
}


@override
int get hashCode => Object.hashAll([runtimeType,bookingId,bookingCode,resourceId,resourceName,workspaceId,workspaceName,startTime,endTime,holdExpiresAt,serverTime,ttlSeconds,holdDurationMinutes,isReused,baseAmount,addonAmount,finalPrice,remainingHoldAttempts,maxHoldAttempts,penaltyBlockMinutes,isBookingSuspended,bookingSuspendedUntil]);

@override
String toString() {
  return 'HoldResourceResult(bookingId: $bookingId, bookingCode: $bookingCode, resourceId: $resourceId, resourceName: $resourceName, workspaceId: $workspaceId, workspaceName: $workspaceName, startTime: $startTime, endTime: $endTime, holdExpiresAt: $holdExpiresAt, serverTime: $serverTime, ttlSeconds: $ttlSeconds, holdDurationMinutes: $holdDurationMinutes, isReused: $isReused, baseAmount: $baseAmount, addonAmount: $addonAmount, finalPrice: $finalPrice, remainingHoldAttempts: $remainingHoldAttempts, maxHoldAttempts: $maxHoldAttempts, penaltyBlockMinutes: $penaltyBlockMinutes, isBookingSuspended: $isBookingSuspended, bookingSuspendedUntil: $bookingSuspendedUntil)';
}


}

/// @nodoc
abstract mixin class $HoldResourceResultCopyWith<$Res>  {
  factory $HoldResourceResultCopyWith(HoldResourceResult value, $Res Function(HoldResourceResult) _then) = _$HoldResourceResultCopyWithImpl;
@useResult
$Res call({
 int? bookingId, String? bookingCode, int? resourceId, String? resourceName, int? workspaceId, String? workspaceName, String? startTime, String? endTime, String? holdExpiresAt, String? serverTime, int ttlSeconds, int? holdDurationMinutes, bool isReused, double? baseAmount, double? addonAmount, double? finalPrice, int? remainingHoldAttempts, int? maxHoldAttempts, int? penaltyBlockMinutes, bool isBookingSuspended, String? bookingSuspendedUntil
});




}
/// @nodoc
class _$HoldResourceResultCopyWithImpl<$Res>
    implements $HoldResourceResultCopyWith<$Res> {
  _$HoldResourceResultCopyWithImpl(this._self, this._then);

  final HoldResourceResult _self;
  final $Res Function(HoldResourceResult) _then;

/// Create a copy of HoldResourceResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = freezed,Object? bookingCode = freezed,Object? resourceId = freezed,Object? resourceName = freezed,Object? workspaceId = freezed,Object? workspaceName = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? holdExpiresAt = freezed,Object? serverTime = freezed,Object? ttlSeconds = null,Object? holdDurationMinutes = freezed,Object? isReused = null,Object? baseAmount = freezed,Object? addonAmount = freezed,Object? finalPrice = freezed,Object? remainingHoldAttempts = freezed,Object? maxHoldAttempts = freezed,Object? penaltyBlockMinutes = freezed,Object? isBookingSuspended = null,Object? bookingSuspendedUntil = freezed,}) {
  return _then(_self.copyWith(
bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int?,bookingCode: freezed == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,holdExpiresAt: freezed == holdExpiresAt ? _self.holdExpiresAt : holdExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String?,ttlSeconds: null == ttlSeconds ? _self.ttlSeconds : ttlSeconds // ignore: cast_nullable_to_non_nullable
as int,holdDurationMinutes: freezed == holdDurationMinutes ? _self.holdDurationMinutes : holdDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,isReused: null == isReused ? _self.isReused : isReused // ignore: cast_nullable_to_non_nullable
as bool,baseAmount: freezed == baseAmount ? _self.baseAmount : baseAmount // ignore: cast_nullable_to_non_nullable
as double?,addonAmount: freezed == addonAmount ? _self.addonAmount : addonAmount // ignore: cast_nullable_to_non_nullable
as double?,finalPrice: freezed == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double?,remainingHoldAttempts: freezed == remainingHoldAttempts ? _self.remainingHoldAttempts : remainingHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,maxHoldAttempts: freezed == maxHoldAttempts ? _self.maxHoldAttempts : maxHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,penaltyBlockMinutes: freezed == penaltyBlockMinutes ? _self.penaltyBlockMinutes : penaltyBlockMinutes // ignore: cast_nullable_to_non_nullable
as int?,isBookingSuspended: null == isBookingSuspended ? _self.isBookingSuspended : isBookingSuspended // ignore: cast_nullable_to_non_nullable
as bool,bookingSuspendedUntil: freezed == bookingSuspendedUntil ? _self.bookingSuspendedUntil : bookingSuspendedUntil // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HoldResourceResult].
extension HoldResourceResultPatterns on HoldResourceResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HoldResourceResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HoldResourceResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HoldResourceResult value)  $default,){
final _that = this;
switch (_that) {
case _HoldResourceResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HoldResourceResult value)?  $default,){
final _that = this;
switch (_that) {
case _HoldResourceResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? bookingId,  String? bookingCode,  int? resourceId,  String? resourceName,  int? workspaceId,  String? workspaceName,  String? startTime,  String? endTime,  String? holdExpiresAt,  String? serverTime,  int ttlSeconds,  int? holdDurationMinutes,  bool isReused,  double? baseAmount,  double? addonAmount,  double? finalPrice,  int? remainingHoldAttempts,  int? maxHoldAttempts,  int? penaltyBlockMinutes,  bool isBookingSuspended,  String? bookingSuspendedUntil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HoldResourceResult() when $default != null:
return $default(_that.bookingId,_that.bookingCode,_that.resourceId,_that.resourceName,_that.workspaceId,_that.workspaceName,_that.startTime,_that.endTime,_that.holdExpiresAt,_that.serverTime,_that.ttlSeconds,_that.holdDurationMinutes,_that.isReused,_that.baseAmount,_that.addonAmount,_that.finalPrice,_that.remainingHoldAttempts,_that.maxHoldAttempts,_that.penaltyBlockMinutes,_that.isBookingSuspended,_that.bookingSuspendedUntil);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? bookingId,  String? bookingCode,  int? resourceId,  String? resourceName,  int? workspaceId,  String? workspaceName,  String? startTime,  String? endTime,  String? holdExpiresAt,  String? serverTime,  int ttlSeconds,  int? holdDurationMinutes,  bool isReused,  double? baseAmount,  double? addonAmount,  double? finalPrice,  int? remainingHoldAttempts,  int? maxHoldAttempts,  int? penaltyBlockMinutes,  bool isBookingSuspended,  String? bookingSuspendedUntil)  $default,) {final _that = this;
switch (_that) {
case _HoldResourceResult():
return $default(_that.bookingId,_that.bookingCode,_that.resourceId,_that.resourceName,_that.workspaceId,_that.workspaceName,_that.startTime,_that.endTime,_that.holdExpiresAt,_that.serverTime,_that.ttlSeconds,_that.holdDurationMinutes,_that.isReused,_that.baseAmount,_that.addonAmount,_that.finalPrice,_that.remainingHoldAttempts,_that.maxHoldAttempts,_that.penaltyBlockMinutes,_that.isBookingSuspended,_that.bookingSuspendedUntil);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? bookingId,  String? bookingCode,  int? resourceId,  String? resourceName,  int? workspaceId,  String? workspaceName,  String? startTime,  String? endTime,  String? holdExpiresAt,  String? serverTime,  int ttlSeconds,  int? holdDurationMinutes,  bool isReused,  double? baseAmount,  double? addonAmount,  double? finalPrice,  int? remainingHoldAttempts,  int? maxHoldAttempts,  int? penaltyBlockMinutes,  bool isBookingSuspended,  String? bookingSuspendedUntil)?  $default,) {final _that = this;
switch (_that) {
case _HoldResourceResult() when $default != null:
return $default(_that.bookingId,_that.bookingCode,_that.resourceId,_that.resourceName,_that.workspaceId,_that.workspaceName,_that.startTime,_that.endTime,_that.holdExpiresAt,_that.serverTime,_that.ttlSeconds,_that.holdDurationMinutes,_that.isReused,_that.baseAmount,_that.addonAmount,_that.finalPrice,_that.remainingHoldAttempts,_that.maxHoldAttempts,_that.penaltyBlockMinutes,_that.isBookingSuspended,_that.bookingSuspendedUntil);case _:
  return null;

}
}

}

/// @nodoc


class _HoldResourceResult implements HoldResourceResult {
  const _HoldResourceResult({this.bookingId, this.bookingCode, this.resourceId, this.resourceName, this.workspaceId, this.workspaceName, this.startTime, this.endTime, this.holdExpiresAt, this.serverTime, this.ttlSeconds = 0, this.holdDurationMinutes, this.isReused = false, this.baseAmount, this.addonAmount, this.finalPrice, this.remainingHoldAttempts, this.maxHoldAttempts, this.penaltyBlockMinutes, this.isBookingSuspended = false, this.bookingSuspendedUntil});
  

@override final  int? bookingId;
@override final  String? bookingCode;
@override final  int? resourceId;
@override final  String? resourceName;
@override final  int? workspaceId;
@override final  String? workspaceName;
@override final  String? startTime;
@override final  String? endTime;
@override final  String? holdExpiresAt;
@override final  String? serverTime;
@override@JsonKey() final  int ttlSeconds;
@override final  int? holdDurationMinutes;
@override@JsonKey() final  bool isReused;
@override final  double? baseAmount;
@override final  double? addonAmount;
@override final  double? finalPrice;
@override final  int? remainingHoldAttempts;
@override final  int? maxHoldAttempts;
@override final  int? penaltyBlockMinutes;
@override@JsonKey() final  bool isBookingSuspended;
@override final  String? bookingSuspendedUntil;

/// Create a copy of HoldResourceResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HoldResourceResultCopyWith<_HoldResourceResult> get copyWith => __$HoldResourceResultCopyWithImpl<_HoldResourceResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HoldResourceResult&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.holdExpiresAt, holdExpiresAt) || other.holdExpiresAt == holdExpiresAt)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.ttlSeconds, ttlSeconds) || other.ttlSeconds == ttlSeconds)&&(identical(other.holdDurationMinutes, holdDurationMinutes) || other.holdDurationMinutes == holdDurationMinutes)&&(identical(other.isReused, isReused) || other.isReused == isReused)&&(identical(other.baseAmount, baseAmount) || other.baseAmount == baseAmount)&&(identical(other.addonAmount, addonAmount) || other.addonAmount == addonAmount)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.remainingHoldAttempts, remainingHoldAttempts) || other.remainingHoldAttempts == remainingHoldAttempts)&&(identical(other.maxHoldAttempts, maxHoldAttempts) || other.maxHoldAttempts == maxHoldAttempts)&&(identical(other.penaltyBlockMinutes, penaltyBlockMinutes) || other.penaltyBlockMinutes == penaltyBlockMinutes)&&(identical(other.isBookingSuspended, isBookingSuspended) || other.isBookingSuspended == isBookingSuspended)&&(identical(other.bookingSuspendedUntil, bookingSuspendedUntil) || other.bookingSuspendedUntil == bookingSuspendedUntil));
}


@override
int get hashCode => Object.hashAll([runtimeType,bookingId,bookingCode,resourceId,resourceName,workspaceId,workspaceName,startTime,endTime,holdExpiresAt,serverTime,ttlSeconds,holdDurationMinutes,isReused,baseAmount,addonAmount,finalPrice,remainingHoldAttempts,maxHoldAttempts,penaltyBlockMinutes,isBookingSuspended,bookingSuspendedUntil]);

@override
String toString() {
  return 'HoldResourceResult(bookingId: $bookingId, bookingCode: $bookingCode, resourceId: $resourceId, resourceName: $resourceName, workspaceId: $workspaceId, workspaceName: $workspaceName, startTime: $startTime, endTime: $endTime, holdExpiresAt: $holdExpiresAt, serverTime: $serverTime, ttlSeconds: $ttlSeconds, holdDurationMinutes: $holdDurationMinutes, isReused: $isReused, baseAmount: $baseAmount, addonAmount: $addonAmount, finalPrice: $finalPrice, remainingHoldAttempts: $remainingHoldAttempts, maxHoldAttempts: $maxHoldAttempts, penaltyBlockMinutes: $penaltyBlockMinutes, isBookingSuspended: $isBookingSuspended, bookingSuspendedUntil: $bookingSuspendedUntil)';
}


}

/// @nodoc
abstract mixin class _$HoldResourceResultCopyWith<$Res> implements $HoldResourceResultCopyWith<$Res> {
  factory _$HoldResourceResultCopyWith(_HoldResourceResult value, $Res Function(_HoldResourceResult) _then) = __$HoldResourceResultCopyWithImpl;
@override @useResult
$Res call({
 int? bookingId, String? bookingCode, int? resourceId, String? resourceName, int? workspaceId, String? workspaceName, String? startTime, String? endTime, String? holdExpiresAt, String? serverTime, int ttlSeconds, int? holdDurationMinutes, bool isReused, double? baseAmount, double? addonAmount, double? finalPrice, int? remainingHoldAttempts, int? maxHoldAttempts, int? penaltyBlockMinutes, bool isBookingSuspended, String? bookingSuspendedUntil
});




}
/// @nodoc
class __$HoldResourceResultCopyWithImpl<$Res>
    implements _$HoldResourceResultCopyWith<$Res> {
  __$HoldResourceResultCopyWithImpl(this._self, this._then);

  final _HoldResourceResult _self;
  final $Res Function(_HoldResourceResult) _then;

/// Create a copy of HoldResourceResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = freezed,Object? bookingCode = freezed,Object? resourceId = freezed,Object? resourceName = freezed,Object? workspaceId = freezed,Object? workspaceName = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? holdExpiresAt = freezed,Object? serverTime = freezed,Object? ttlSeconds = null,Object? holdDurationMinutes = freezed,Object? isReused = null,Object? baseAmount = freezed,Object? addonAmount = freezed,Object? finalPrice = freezed,Object? remainingHoldAttempts = freezed,Object? maxHoldAttempts = freezed,Object? penaltyBlockMinutes = freezed,Object? isBookingSuspended = null,Object? bookingSuspendedUntil = freezed,}) {
  return _then(_HoldResourceResult(
bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int?,bookingCode: freezed == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,holdExpiresAt: freezed == holdExpiresAt ? _self.holdExpiresAt : holdExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String?,ttlSeconds: null == ttlSeconds ? _self.ttlSeconds : ttlSeconds // ignore: cast_nullable_to_non_nullable
as int,holdDurationMinutes: freezed == holdDurationMinutes ? _self.holdDurationMinutes : holdDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,isReused: null == isReused ? _self.isReused : isReused // ignore: cast_nullable_to_non_nullable
as bool,baseAmount: freezed == baseAmount ? _self.baseAmount : baseAmount // ignore: cast_nullable_to_non_nullable
as double?,addonAmount: freezed == addonAmount ? _self.addonAmount : addonAmount // ignore: cast_nullable_to_non_nullable
as double?,finalPrice: freezed == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double?,remainingHoldAttempts: freezed == remainingHoldAttempts ? _self.remainingHoldAttempts : remainingHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,maxHoldAttempts: freezed == maxHoldAttempts ? _self.maxHoldAttempts : maxHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,penaltyBlockMinutes: freezed == penaltyBlockMinutes ? _self.penaltyBlockMinutes : penaltyBlockMinutes // ignore: cast_nullable_to_non_nullable
as int?,isBookingSuspended: null == isBookingSuspended ? _self.isBookingSuspended : isBookingSuspended // ignore: cast_nullable_to_non_nullable
as bool,bookingSuspendedUntil: freezed == bookingSuspendedUntil ? _self.bookingSuspendedUntil : bookingSuspendedUntil // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$BookingRecord {

 int get id; String get bookingCode; BookingStatus get status; BookingConfirmationMode get confirmationMode; String? get holdExpiresAt; int? get remainingSeconds; String? get serverTime; int? get remainingHoldAttempts; int? get maxHoldAttempts; bool? get isBookingSuspended; String? get createdAt; int? get workspaceId; String? get workspaceName; String? get workspaceAddress; String? get workspaceCity; String? get workspaceDistrict; int? get resourceId; String? get resourceCode; String? get resourceName; SeatCategory get resourceCategory; String? get floorName; int? get floorNumber; String? get zoneName; String? get startTime; String? get endTime; double? get durationHours; int get partySize; PriceType get priceType; double? get unitPrice; double? get baseAmount; double? get surchargeAmount; double? get addonAmount; double? get discountAmount; double? get taxAmount; double? get serviceFeeAmount; double get finalPrice; String? get customerName; String? get customerEmail; String? get customerPhone; String? get qrTokenHash; String? get cancelReason; String? get cancelSource; String? get cancelledAt; double? get refundPercent; double? get refundAmount;
/// Create a copy of BookingRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingRecordCopyWith<BookingRecord> get copyWith => _$BookingRecordCopyWithImpl<BookingRecord>(this as BookingRecord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.confirmationMode, confirmationMode) || other.confirmationMode == confirmationMode)&&(identical(other.holdExpiresAt, holdExpiresAt) || other.holdExpiresAt == holdExpiresAt)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.remainingHoldAttempts, remainingHoldAttempts) || other.remainingHoldAttempts == remainingHoldAttempts)&&(identical(other.maxHoldAttempts, maxHoldAttempts) || other.maxHoldAttempts == maxHoldAttempts)&&(identical(other.isBookingSuspended, isBookingSuspended) || other.isBookingSuspended == isBookingSuspended)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.workspaceAddress, workspaceAddress) || other.workspaceAddress == workspaceAddress)&&(identical(other.workspaceCity, workspaceCity) || other.workspaceCity == workspaceCity)&&(identical(other.workspaceDistrict, workspaceDistrict) || other.workspaceDistrict == workspaceDistrict)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceCode, resourceCode) || other.resourceCode == resourceCode)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.floorName, floorName) || other.floorName == floorName)&&(identical(other.floorNumber, floorNumber) || other.floorNumber == floorNumber)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.durationHours, durationHours) || other.durationHours == durationHours)&&(identical(other.partySize, partySize) || other.partySize == partySize)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.baseAmount, baseAmount) || other.baseAmount == baseAmount)&&(identical(other.surchargeAmount, surchargeAmount) || other.surchargeAmount == surchargeAmount)&&(identical(other.addonAmount, addonAmount) || other.addonAmount == addonAmount)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.serviceFeeAmount, serviceFeeAmount) || other.serviceFeeAmount == serviceFeeAmount)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerEmail, customerEmail) || other.customerEmail == customerEmail)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.qrTokenHash, qrTokenHash) || other.qrTokenHash == qrTokenHash)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.cancelSource, cancelSource) || other.cancelSource == cancelSource)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,bookingCode,status,confirmationMode,holdExpiresAt,remainingSeconds,serverTime,remainingHoldAttempts,maxHoldAttempts,isBookingSuspended,createdAt,workspaceId,workspaceName,workspaceAddress,workspaceCity,workspaceDistrict,resourceId,resourceCode,resourceName,resourceCategory,floorName,floorNumber,zoneName,startTime,endTime,durationHours,partySize,priceType,unitPrice,baseAmount,surchargeAmount,addonAmount,discountAmount,taxAmount,serviceFeeAmount,finalPrice,customerName,customerEmail,customerPhone,qrTokenHash,cancelReason,cancelSource,cancelledAt,refundPercent,refundAmount]);

@override
String toString() {
  return 'BookingRecord(id: $id, bookingCode: $bookingCode, status: $status, confirmationMode: $confirmationMode, holdExpiresAt: $holdExpiresAt, remainingSeconds: $remainingSeconds, serverTime: $serverTime, remainingHoldAttempts: $remainingHoldAttempts, maxHoldAttempts: $maxHoldAttempts, isBookingSuspended: $isBookingSuspended, createdAt: $createdAt, workspaceId: $workspaceId, workspaceName: $workspaceName, workspaceAddress: $workspaceAddress, workspaceCity: $workspaceCity, workspaceDistrict: $workspaceDistrict, resourceId: $resourceId, resourceCode: $resourceCode, resourceName: $resourceName, resourceCategory: $resourceCategory, floorName: $floorName, floorNumber: $floorNumber, zoneName: $zoneName, startTime: $startTime, endTime: $endTime, durationHours: $durationHours, partySize: $partySize, priceType: $priceType, unitPrice: $unitPrice, baseAmount: $baseAmount, surchargeAmount: $surchargeAmount, addonAmount: $addonAmount, discountAmount: $discountAmount, taxAmount: $taxAmount, serviceFeeAmount: $serviceFeeAmount, finalPrice: $finalPrice, customerName: $customerName, customerEmail: $customerEmail, customerPhone: $customerPhone, qrTokenHash: $qrTokenHash, cancelReason: $cancelReason, cancelSource: $cancelSource, cancelledAt: $cancelledAt, refundPercent: $refundPercent, refundAmount: $refundAmount)';
}


}

/// @nodoc
abstract mixin class $BookingRecordCopyWith<$Res>  {
  factory $BookingRecordCopyWith(BookingRecord value, $Res Function(BookingRecord) _then) = _$BookingRecordCopyWithImpl;
@useResult
$Res call({
 int id, String bookingCode, BookingStatus status, BookingConfirmationMode confirmationMode, String? holdExpiresAt, int? remainingSeconds, String? serverTime, int? remainingHoldAttempts, int? maxHoldAttempts, bool? isBookingSuspended, String? createdAt, int? workspaceId, String? workspaceName, String? workspaceAddress, String? workspaceCity, String? workspaceDistrict, int? resourceId, String? resourceCode, String? resourceName, SeatCategory resourceCategory, String? floorName, int? floorNumber, String? zoneName, String? startTime, String? endTime, double? durationHours, int partySize, PriceType priceType, double? unitPrice, double? baseAmount, double? surchargeAmount, double? addonAmount, double? discountAmount, double? taxAmount, double? serviceFeeAmount, double finalPrice, String? customerName, String? customerEmail, String? customerPhone, String? qrTokenHash, String? cancelReason, String? cancelSource, String? cancelledAt, double? refundPercent, double? refundAmount
});




}
/// @nodoc
class _$BookingRecordCopyWithImpl<$Res>
    implements $BookingRecordCopyWith<$Res> {
  _$BookingRecordCopyWithImpl(this._self, this._then);

  final BookingRecord _self;
  final $Res Function(BookingRecord) _then;

/// Create a copy of BookingRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingCode = null,Object? status = null,Object? confirmationMode = null,Object? holdExpiresAt = freezed,Object? remainingSeconds = freezed,Object? serverTime = freezed,Object? remainingHoldAttempts = freezed,Object? maxHoldAttempts = freezed,Object? isBookingSuspended = freezed,Object? createdAt = freezed,Object? workspaceId = freezed,Object? workspaceName = freezed,Object? workspaceAddress = freezed,Object? workspaceCity = freezed,Object? workspaceDistrict = freezed,Object? resourceId = freezed,Object? resourceCode = freezed,Object? resourceName = freezed,Object? resourceCategory = null,Object? floorName = freezed,Object? floorNumber = freezed,Object? zoneName = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? durationHours = freezed,Object? partySize = null,Object? priceType = null,Object? unitPrice = freezed,Object? baseAmount = freezed,Object? surchargeAmount = freezed,Object? addonAmount = freezed,Object? discountAmount = freezed,Object? taxAmount = freezed,Object? serviceFeeAmount = freezed,Object? finalPrice = null,Object? customerName = freezed,Object? customerEmail = freezed,Object? customerPhone = freezed,Object? qrTokenHash = freezed,Object? cancelReason = freezed,Object? cancelSource = freezed,Object? cancelledAt = freezed,Object? refundPercent = freezed,Object? refundAmount = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,confirmationMode: null == confirmationMode ? _self.confirmationMode : confirmationMode // ignore: cast_nullable_to_non_nullable
as BookingConfirmationMode,holdExpiresAt: freezed == holdExpiresAt ? _self.holdExpiresAt : holdExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,remainingSeconds: freezed == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int?,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String?,remainingHoldAttempts: freezed == remainingHoldAttempts ? _self.remainingHoldAttempts : remainingHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,maxHoldAttempts: freezed == maxHoldAttempts ? _self.maxHoldAttempts : maxHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,isBookingSuspended: freezed == isBookingSuspended ? _self.isBookingSuspended : isBookingSuspended // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,workspaceAddress: freezed == workspaceAddress ? _self.workspaceAddress : workspaceAddress // ignore: cast_nullable_to_non_nullable
as String?,workspaceCity: freezed == workspaceCity ? _self.workspaceCity : workspaceCity // ignore: cast_nullable_to_non_nullable
as String?,workspaceDistrict: freezed == workspaceDistrict ? _self.workspaceDistrict : workspaceDistrict // ignore: cast_nullable_to_non_nullable
as String?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,resourceCode: freezed == resourceCode ? _self.resourceCode : resourceCode // ignore: cast_nullable_to_non_nullable
as String?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,resourceCategory: null == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as SeatCategory,floorName: freezed == floorName ? _self.floorName : floorName // ignore: cast_nullable_to_non_nullable
as String?,floorNumber: freezed == floorNumber ? _self.floorNumber : floorNumber // ignore: cast_nullable_to_non_nullable
as int?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,durationHours: freezed == durationHours ? _self.durationHours : durationHours // ignore: cast_nullable_to_non_nullable
as double?,partySize: null == partySize ? _self.partySize : partySize // ignore: cast_nullable_to_non_nullable
as int,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double?,baseAmount: freezed == baseAmount ? _self.baseAmount : baseAmount // ignore: cast_nullable_to_non_nullable
as double?,surchargeAmount: freezed == surchargeAmount ? _self.surchargeAmount : surchargeAmount // ignore: cast_nullable_to_non_nullable
as double?,addonAmount: freezed == addonAmount ? _self.addonAmount : addonAmount // ignore: cast_nullable_to_non_nullable
as double?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as double?,serviceFeeAmount: freezed == serviceFeeAmount ? _self.serviceFeeAmount : serviceFeeAmount // ignore: cast_nullable_to_non_nullable
as double?,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerEmail: freezed == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,qrTokenHash: freezed == qrTokenHash ? _self.qrTokenHash : qrTokenHash // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,cancelSource: freezed == cancelSource ? _self.cancelSource : cancelSource // ignore: cast_nullable_to_non_nullable
as String?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as String?,refundPercent: freezed == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double?,refundAmount: freezed == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingRecord].
extension BookingRecordPatterns on BookingRecord {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingRecord() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingRecord value)  $default,){
final _that = this;
switch (_that) {
case _BookingRecord():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingRecord value)?  $default,){
final _that = this;
switch (_that) {
case _BookingRecord() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String bookingCode,  BookingStatus status,  BookingConfirmationMode confirmationMode,  String? holdExpiresAt,  int? remainingSeconds,  String? serverTime,  int? remainingHoldAttempts,  int? maxHoldAttempts,  bool? isBookingSuspended,  String? createdAt,  int? workspaceId,  String? workspaceName,  String? workspaceAddress,  String? workspaceCity,  String? workspaceDistrict,  int? resourceId,  String? resourceCode,  String? resourceName,  SeatCategory resourceCategory,  String? floorName,  int? floorNumber,  String? zoneName,  String? startTime,  String? endTime,  double? durationHours,  int partySize,  PriceType priceType,  double? unitPrice,  double? baseAmount,  double? surchargeAmount,  double? addonAmount,  double? discountAmount,  double? taxAmount,  double? serviceFeeAmount,  double finalPrice,  String? customerName,  String? customerEmail,  String? customerPhone,  String? qrTokenHash,  String? cancelReason,  String? cancelSource,  String? cancelledAt,  double? refundPercent,  double? refundAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingRecord() when $default != null:
return $default(_that.id,_that.bookingCode,_that.status,_that.confirmationMode,_that.holdExpiresAt,_that.remainingSeconds,_that.serverTime,_that.remainingHoldAttempts,_that.maxHoldAttempts,_that.isBookingSuspended,_that.createdAt,_that.workspaceId,_that.workspaceName,_that.workspaceAddress,_that.workspaceCity,_that.workspaceDistrict,_that.resourceId,_that.resourceCode,_that.resourceName,_that.resourceCategory,_that.floorName,_that.floorNumber,_that.zoneName,_that.startTime,_that.endTime,_that.durationHours,_that.partySize,_that.priceType,_that.unitPrice,_that.baseAmount,_that.surchargeAmount,_that.addonAmount,_that.discountAmount,_that.taxAmount,_that.serviceFeeAmount,_that.finalPrice,_that.customerName,_that.customerEmail,_that.customerPhone,_that.qrTokenHash,_that.cancelReason,_that.cancelSource,_that.cancelledAt,_that.refundPercent,_that.refundAmount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String bookingCode,  BookingStatus status,  BookingConfirmationMode confirmationMode,  String? holdExpiresAt,  int? remainingSeconds,  String? serverTime,  int? remainingHoldAttempts,  int? maxHoldAttempts,  bool? isBookingSuspended,  String? createdAt,  int? workspaceId,  String? workspaceName,  String? workspaceAddress,  String? workspaceCity,  String? workspaceDistrict,  int? resourceId,  String? resourceCode,  String? resourceName,  SeatCategory resourceCategory,  String? floorName,  int? floorNumber,  String? zoneName,  String? startTime,  String? endTime,  double? durationHours,  int partySize,  PriceType priceType,  double? unitPrice,  double? baseAmount,  double? surchargeAmount,  double? addonAmount,  double? discountAmount,  double? taxAmount,  double? serviceFeeAmount,  double finalPrice,  String? customerName,  String? customerEmail,  String? customerPhone,  String? qrTokenHash,  String? cancelReason,  String? cancelSource,  String? cancelledAt,  double? refundPercent,  double? refundAmount)  $default,) {final _that = this;
switch (_that) {
case _BookingRecord():
return $default(_that.id,_that.bookingCode,_that.status,_that.confirmationMode,_that.holdExpiresAt,_that.remainingSeconds,_that.serverTime,_that.remainingHoldAttempts,_that.maxHoldAttempts,_that.isBookingSuspended,_that.createdAt,_that.workspaceId,_that.workspaceName,_that.workspaceAddress,_that.workspaceCity,_that.workspaceDistrict,_that.resourceId,_that.resourceCode,_that.resourceName,_that.resourceCategory,_that.floorName,_that.floorNumber,_that.zoneName,_that.startTime,_that.endTime,_that.durationHours,_that.partySize,_that.priceType,_that.unitPrice,_that.baseAmount,_that.surchargeAmount,_that.addonAmount,_that.discountAmount,_that.taxAmount,_that.serviceFeeAmount,_that.finalPrice,_that.customerName,_that.customerEmail,_that.customerPhone,_that.qrTokenHash,_that.cancelReason,_that.cancelSource,_that.cancelledAt,_that.refundPercent,_that.refundAmount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String bookingCode,  BookingStatus status,  BookingConfirmationMode confirmationMode,  String? holdExpiresAt,  int? remainingSeconds,  String? serverTime,  int? remainingHoldAttempts,  int? maxHoldAttempts,  bool? isBookingSuspended,  String? createdAt,  int? workspaceId,  String? workspaceName,  String? workspaceAddress,  String? workspaceCity,  String? workspaceDistrict,  int? resourceId,  String? resourceCode,  String? resourceName,  SeatCategory resourceCategory,  String? floorName,  int? floorNumber,  String? zoneName,  String? startTime,  String? endTime,  double? durationHours,  int partySize,  PriceType priceType,  double? unitPrice,  double? baseAmount,  double? surchargeAmount,  double? addonAmount,  double? discountAmount,  double? taxAmount,  double? serviceFeeAmount,  double finalPrice,  String? customerName,  String? customerEmail,  String? customerPhone,  String? qrTokenHash,  String? cancelReason,  String? cancelSource,  String? cancelledAt,  double? refundPercent,  double? refundAmount)?  $default,) {final _that = this;
switch (_that) {
case _BookingRecord() when $default != null:
return $default(_that.id,_that.bookingCode,_that.status,_that.confirmationMode,_that.holdExpiresAt,_that.remainingSeconds,_that.serverTime,_that.remainingHoldAttempts,_that.maxHoldAttempts,_that.isBookingSuspended,_that.createdAt,_that.workspaceId,_that.workspaceName,_that.workspaceAddress,_that.workspaceCity,_that.workspaceDistrict,_that.resourceId,_that.resourceCode,_that.resourceName,_that.resourceCategory,_that.floorName,_that.floorNumber,_that.zoneName,_that.startTime,_that.endTime,_that.durationHours,_that.partySize,_that.priceType,_that.unitPrice,_that.baseAmount,_that.surchargeAmount,_that.addonAmount,_that.discountAmount,_that.taxAmount,_that.serviceFeeAmount,_that.finalPrice,_that.customerName,_that.customerEmail,_that.customerPhone,_that.qrTokenHash,_that.cancelReason,_that.cancelSource,_that.cancelledAt,_that.refundPercent,_that.refundAmount);case _:
  return null;

}
}

}

/// @nodoc


class _BookingRecord implements BookingRecord {
  const _BookingRecord({required this.id, required this.bookingCode, required this.status, this.confirmationMode = BookingConfirmationMode.instant, this.holdExpiresAt, this.remainingSeconds, this.serverTime, this.remainingHoldAttempts, this.maxHoldAttempts, this.isBookingSuspended, this.createdAt, this.workspaceId, this.workspaceName, this.workspaceAddress, this.workspaceCity, this.workspaceDistrict, this.resourceId, this.resourceCode, this.resourceName, this.resourceCategory = SeatCategory.desk, this.floorName, this.floorNumber, this.zoneName, this.startTime, this.endTime, this.durationHours, this.partySize = 1, this.priceType = PriceType.hourly, this.unitPrice, this.baseAmount, this.surchargeAmount, this.addonAmount, this.discountAmount, this.taxAmount, this.serviceFeeAmount, this.finalPrice = 0, this.customerName, this.customerEmail, this.customerPhone, this.qrTokenHash, this.cancelReason, this.cancelSource, this.cancelledAt, this.refundPercent, this.refundAmount});
  

@override final  int id;
@override final  String bookingCode;
@override final  BookingStatus status;
@override@JsonKey() final  BookingConfirmationMode confirmationMode;
@override final  String? holdExpiresAt;
@override final  int? remainingSeconds;
@override final  String? serverTime;
@override final  int? remainingHoldAttempts;
@override final  int? maxHoldAttempts;
@override final  bool? isBookingSuspended;
@override final  String? createdAt;
@override final  int? workspaceId;
@override final  String? workspaceName;
@override final  String? workspaceAddress;
@override final  String? workspaceCity;
@override final  String? workspaceDistrict;
@override final  int? resourceId;
@override final  String? resourceCode;
@override final  String? resourceName;
@override@JsonKey() final  SeatCategory resourceCategory;
@override final  String? floorName;
@override final  int? floorNumber;
@override final  String? zoneName;
@override final  String? startTime;
@override final  String? endTime;
@override final  double? durationHours;
@override@JsonKey() final  int partySize;
@override@JsonKey() final  PriceType priceType;
@override final  double? unitPrice;
@override final  double? baseAmount;
@override final  double? surchargeAmount;
@override final  double? addonAmount;
@override final  double? discountAmount;
@override final  double? taxAmount;
@override final  double? serviceFeeAmount;
@override@JsonKey() final  double finalPrice;
@override final  String? customerName;
@override final  String? customerEmail;
@override final  String? customerPhone;
@override final  String? qrTokenHash;
@override final  String? cancelReason;
@override final  String? cancelSource;
@override final  String? cancelledAt;
@override final  double? refundPercent;
@override final  double? refundAmount;

/// Create a copy of BookingRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingRecordCopyWith<_BookingRecord> get copyWith => __$BookingRecordCopyWithImpl<_BookingRecord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.confirmationMode, confirmationMode) || other.confirmationMode == confirmationMode)&&(identical(other.holdExpiresAt, holdExpiresAt) || other.holdExpiresAt == holdExpiresAt)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.remainingHoldAttempts, remainingHoldAttempts) || other.remainingHoldAttempts == remainingHoldAttempts)&&(identical(other.maxHoldAttempts, maxHoldAttempts) || other.maxHoldAttempts == maxHoldAttempts)&&(identical(other.isBookingSuspended, isBookingSuspended) || other.isBookingSuspended == isBookingSuspended)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.workspaceAddress, workspaceAddress) || other.workspaceAddress == workspaceAddress)&&(identical(other.workspaceCity, workspaceCity) || other.workspaceCity == workspaceCity)&&(identical(other.workspaceDistrict, workspaceDistrict) || other.workspaceDistrict == workspaceDistrict)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceCode, resourceCode) || other.resourceCode == resourceCode)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.floorName, floorName) || other.floorName == floorName)&&(identical(other.floorNumber, floorNumber) || other.floorNumber == floorNumber)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.durationHours, durationHours) || other.durationHours == durationHours)&&(identical(other.partySize, partySize) || other.partySize == partySize)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.baseAmount, baseAmount) || other.baseAmount == baseAmount)&&(identical(other.surchargeAmount, surchargeAmount) || other.surchargeAmount == surchargeAmount)&&(identical(other.addonAmount, addonAmount) || other.addonAmount == addonAmount)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.serviceFeeAmount, serviceFeeAmount) || other.serviceFeeAmount == serviceFeeAmount)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerEmail, customerEmail) || other.customerEmail == customerEmail)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.qrTokenHash, qrTokenHash) || other.qrTokenHash == qrTokenHash)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.cancelSource, cancelSource) || other.cancelSource == cancelSource)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,bookingCode,status,confirmationMode,holdExpiresAt,remainingSeconds,serverTime,remainingHoldAttempts,maxHoldAttempts,isBookingSuspended,createdAt,workspaceId,workspaceName,workspaceAddress,workspaceCity,workspaceDistrict,resourceId,resourceCode,resourceName,resourceCategory,floorName,floorNumber,zoneName,startTime,endTime,durationHours,partySize,priceType,unitPrice,baseAmount,surchargeAmount,addonAmount,discountAmount,taxAmount,serviceFeeAmount,finalPrice,customerName,customerEmail,customerPhone,qrTokenHash,cancelReason,cancelSource,cancelledAt,refundPercent,refundAmount]);

@override
String toString() {
  return 'BookingRecord(id: $id, bookingCode: $bookingCode, status: $status, confirmationMode: $confirmationMode, holdExpiresAt: $holdExpiresAt, remainingSeconds: $remainingSeconds, serverTime: $serverTime, remainingHoldAttempts: $remainingHoldAttempts, maxHoldAttempts: $maxHoldAttempts, isBookingSuspended: $isBookingSuspended, createdAt: $createdAt, workspaceId: $workspaceId, workspaceName: $workspaceName, workspaceAddress: $workspaceAddress, workspaceCity: $workspaceCity, workspaceDistrict: $workspaceDistrict, resourceId: $resourceId, resourceCode: $resourceCode, resourceName: $resourceName, resourceCategory: $resourceCategory, floorName: $floorName, floorNumber: $floorNumber, zoneName: $zoneName, startTime: $startTime, endTime: $endTime, durationHours: $durationHours, partySize: $partySize, priceType: $priceType, unitPrice: $unitPrice, baseAmount: $baseAmount, surchargeAmount: $surchargeAmount, addonAmount: $addonAmount, discountAmount: $discountAmount, taxAmount: $taxAmount, serviceFeeAmount: $serviceFeeAmount, finalPrice: $finalPrice, customerName: $customerName, customerEmail: $customerEmail, customerPhone: $customerPhone, qrTokenHash: $qrTokenHash, cancelReason: $cancelReason, cancelSource: $cancelSource, cancelledAt: $cancelledAt, refundPercent: $refundPercent, refundAmount: $refundAmount)';
}


}

/// @nodoc
abstract mixin class _$BookingRecordCopyWith<$Res> implements $BookingRecordCopyWith<$Res> {
  factory _$BookingRecordCopyWith(_BookingRecord value, $Res Function(_BookingRecord) _then) = __$BookingRecordCopyWithImpl;
@override @useResult
$Res call({
 int id, String bookingCode, BookingStatus status, BookingConfirmationMode confirmationMode, String? holdExpiresAt, int? remainingSeconds, String? serverTime, int? remainingHoldAttempts, int? maxHoldAttempts, bool? isBookingSuspended, String? createdAt, int? workspaceId, String? workspaceName, String? workspaceAddress, String? workspaceCity, String? workspaceDistrict, int? resourceId, String? resourceCode, String? resourceName, SeatCategory resourceCategory, String? floorName, int? floorNumber, String? zoneName, String? startTime, String? endTime, double? durationHours, int partySize, PriceType priceType, double? unitPrice, double? baseAmount, double? surchargeAmount, double? addonAmount, double? discountAmount, double? taxAmount, double? serviceFeeAmount, double finalPrice, String? customerName, String? customerEmail, String? customerPhone, String? qrTokenHash, String? cancelReason, String? cancelSource, String? cancelledAt, double? refundPercent, double? refundAmount
});




}
/// @nodoc
class __$BookingRecordCopyWithImpl<$Res>
    implements _$BookingRecordCopyWith<$Res> {
  __$BookingRecordCopyWithImpl(this._self, this._then);

  final _BookingRecord _self;
  final $Res Function(_BookingRecord) _then;

/// Create a copy of BookingRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingCode = null,Object? status = null,Object? confirmationMode = null,Object? holdExpiresAt = freezed,Object? remainingSeconds = freezed,Object? serverTime = freezed,Object? remainingHoldAttempts = freezed,Object? maxHoldAttempts = freezed,Object? isBookingSuspended = freezed,Object? createdAt = freezed,Object? workspaceId = freezed,Object? workspaceName = freezed,Object? workspaceAddress = freezed,Object? workspaceCity = freezed,Object? workspaceDistrict = freezed,Object? resourceId = freezed,Object? resourceCode = freezed,Object? resourceName = freezed,Object? resourceCategory = null,Object? floorName = freezed,Object? floorNumber = freezed,Object? zoneName = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? durationHours = freezed,Object? partySize = null,Object? priceType = null,Object? unitPrice = freezed,Object? baseAmount = freezed,Object? surchargeAmount = freezed,Object? addonAmount = freezed,Object? discountAmount = freezed,Object? taxAmount = freezed,Object? serviceFeeAmount = freezed,Object? finalPrice = null,Object? customerName = freezed,Object? customerEmail = freezed,Object? customerPhone = freezed,Object? qrTokenHash = freezed,Object? cancelReason = freezed,Object? cancelSource = freezed,Object? cancelledAt = freezed,Object? refundPercent = freezed,Object? refundAmount = freezed,}) {
  return _then(_BookingRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,confirmationMode: null == confirmationMode ? _self.confirmationMode : confirmationMode // ignore: cast_nullable_to_non_nullable
as BookingConfirmationMode,holdExpiresAt: freezed == holdExpiresAt ? _self.holdExpiresAt : holdExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,remainingSeconds: freezed == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int?,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String?,remainingHoldAttempts: freezed == remainingHoldAttempts ? _self.remainingHoldAttempts : remainingHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,maxHoldAttempts: freezed == maxHoldAttempts ? _self.maxHoldAttempts : maxHoldAttempts // ignore: cast_nullable_to_non_nullable
as int?,isBookingSuspended: freezed == isBookingSuspended ? _self.isBookingSuspended : isBookingSuspended // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,workspaceAddress: freezed == workspaceAddress ? _self.workspaceAddress : workspaceAddress // ignore: cast_nullable_to_non_nullable
as String?,workspaceCity: freezed == workspaceCity ? _self.workspaceCity : workspaceCity // ignore: cast_nullable_to_non_nullable
as String?,workspaceDistrict: freezed == workspaceDistrict ? _self.workspaceDistrict : workspaceDistrict // ignore: cast_nullable_to_non_nullable
as String?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,resourceCode: freezed == resourceCode ? _self.resourceCode : resourceCode // ignore: cast_nullable_to_non_nullable
as String?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,resourceCategory: null == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as SeatCategory,floorName: freezed == floorName ? _self.floorName : floorName // ignore: cast_nullable_to_non_nullable
as String?,floorNumber: freezed == floorNumber ? _self.floorNumber : floorNumber // ignore: cast_nullable_to_non_nullable
as int?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,durationHours: freezed == durationHours ? _self.durationHours : durationHours // ignore: cast_nullable_to_non_nullable
as double?,partySize: null == partySize ? _self.partySize : partySize // ignore: cast_nullable_to_non_nullable
as int,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double?,baseAmount: freezed == baseAmount ? _self.baseAmount : baseAmount // ignore: cast_nullable_to_non_nullable
as double?,surchargeAmount: freezed == surchargeAmount ? _self.surchargeAmount : surchargeAmount // ignore: cast_nullable_to_non_nullable
as double?,addonAmount: freezed == addonAmount ? _self.addonAmount : addonAmount // ignore: cast_nullable_to_non_nullable
as double?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as double?,serviceFeeAmount: freezed == serviceFeeAmount ? _self.serviceFeeAmount : serviceFeeAmount // ignore: cast_nullable_to_non_nullable
as double?,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerEmail: freezed == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,qrTokenHash: freezed == qrTokenHash ? _self.qrTokenHash : qrTokenHash // ignore: cast_nullable_to_non_nullable
as String?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,cancelSource: freezed == cancelSource ? _self.cancelSource : cancelSource // ignore: cast_nullable_to_non_nullable
as String?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as String?,refundPercent: freezed == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double?,refundAmount: freezed == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$CancellationRuleItem {

 int get minHoursBeforeStart; double get refundPercent; String get label;
/// Create a copy of CancellationRuleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationRuleItemCopyWith<CancellationRuleItem> get copyWith => _$CancellationRuleItemCopyWithImpl<CancellationRuleItem>(this as CancellationRuleItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancellationRuleItem&&(identical(other.minHoursBeforeStart, minHoursBeforeStart) || other.minHoursBeforeStart == minHoursBeforeStart)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent)&&(identical(other.label, label) || other.label == label));
}


@override
int get hashCode => Object.hash(runtimeType,minHoursBeforeStart,refundPercent,label);

@override
String toString() {
  return 'CancellationRuleItem(minHoursBeforeStart: $minHoursBeforeStart, refundPercent: $refundPercent, label: $label)';
}


}

/// @nodoc
abstract mixin class $CancellationRuleItemCopyWith<$Res>  {
  factory $CancellationRuleItemCopyWith(CancellationRuleItem value, $Res Function(CancellationRuleItem) _then) = _$CancellationRuleItemCopyWithImpl;
@useResult
$Res call({
 int minHoursBeforeStart, double refundPercent, String label
});




}
/// @nodoc
class _$CancellationRuleItemCopyWithImpl<$Res>
    implements $CancellationRuleItemCopyWith<$Res> {
  _$CancellationRuleItemCopyWithImpl(this._self, this._then);

  final CancellationRuleItem _self;
  final $Res Function(CancellationRuleItem) _then;

/// Create a copy of CancellationRuleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minHoursBeforeStart = null,Object? refundPercent = null,Object? label = null,}) {
  return _then(_self.copyWith(
minHoursBeforeStart: null == minHoursBeforeStart ? _self.minHoursBeforeStart : minHoursBeforeStart // ignore: cast_nullable_to_non_nullable
as int,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CancellationRuleItem].
extension CancellationRuleItemPatterns on CancellationRuleItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancellationRuleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancellationRuleItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancellationRuleItem value)  $default,){
final _that = this;
switch (_that) {
case _CancellationRuleItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancellationRuleItem value)?  $default,){
final _that = this;
switch (_that) {
case _CancellationRuleItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minHoursBeforeStart,  double refundPercent,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancellationRuleItem() when $default != null:
return $default(_that.minHoursBeforeStart,_that.refundPercent,_that.label);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minHoursBeforeStart,  double refundPercent,  String label)  $default,) {final _that = this;
switch (_that) {
case _CancellationRuleItem():
return $default(_that.minHoursBeforeStart,_that.refundPercent,_that.label);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minHoursBeforeStart,  double refundPercent,  String label)?  $default,) {final _that = this;
switch (_that) {
case _CancellationRuleItem() when $default != null:
return $default(_that.minHoursBeforeStart,_that.refundPercent,_that.label);case _:
  return null;

}
}

}

/// @nodoc


class _CancellationRuleItem implements CancellationRuleItem {
  const _CancellationRuleItem({required this.minHoursBeforeStart, required this.refundPercent, required this.label});
  

@override final  int minHoursBeforeStart;
@override final  double refundPercent;
@override final  String label;

/// Create a copy of CancellationRuleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationRuleItemCopyWith<_CancellationRuleItem> get copyWith => __$CancellationRuleItemCopyWithImpl<_CancellationRuleItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancellationRuleItem&&(identical(other.minHoursBeforeStart, minHoursBeforeStart) || other.minHoursBeforeStart == minHoursBeforeStart)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent)&&(identical(other.label, label) || other.label == label));
}


@override
int get hashCode => Object.hash(runtimeType,minHoursBeforeStart,refundPercent,label);

@override
String toString() {
  return 'CancellationRuleItem(minHoursBeforeStart: $minHoursBeforeStart, refundPercent: $refundPercent, label: $label)';
}


}

/// @nodoc
abstract mixin class _$CancellationRuleItemCopyWith<$Res> implements $CancellationRuleItemCopyWith<$Res> {
  factory _$CancellationRuleItemCopyWith(_CancellationRuleItem value, $Res Function(_CancellationRuleItem) _then) = __$CancellationRuleItemCopyWithImpl;
@override @useResult
$Res call({
 int minHoursBeforeStart, double refundPercent, String label
});




}
/// @nodoc
class __$CancellationRuleItemCopyWithImpl<$Res>
    implements _$CancellationRuleItemCopyWith<$Res> {
  __$CancellationRuleItemCopyWithImpl(this._self, this._then);

  final _CancellationRuleItem _self;
  final $Res Function(_CancellationRuleItem) _then;

/// Create a copy of CancellationRuleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minHoursBeforeStart = null,Object? refundPercent = null,Object? label = null,}) {
  return _then(_CancellationRuleItem(
minHoursBeforeStart: null == minHoursBeforeStart ? _self.minHoursBeforeStart : minHoursBeforeStart // ignore: cast_nullable_to_non_nullable
as int,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CancellationPreview {

 int get bookingId; String get bookingCode; BookingStatus get status; String? get startTime; int get hoursBeforeStart; double get finalPrice; double get refundPercent; double get refundAmount; bool get canCancel; String? get cancellationPolicyExplanation; List<CancellationRuleItem> get rules;
/// Create a copy of CancellationPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationPreviewCopyWith<CancellationPreview> get copyWith => _$CancellationPreviewCopyWithImpl<CancellationPreview>(this as CancellationPreview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancellationPreview&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.hoursBeforeStart, hoursBeforeStart) || other.hoursBeforeStart == hoursBeforeStart)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.canCancel, canCancel) || other.canCancel == canCancel)&&(identical(other.cancellationPolicyExplanation, cancellationPolicyExplanation) || other.cancellationPolicyExplanation == cancellationPolicyExplanation)&&const DeepCollectionEquality().equals(other.rules, rules));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,bookingCode,status,startTime,hoursBeforeStart,finalPrice,refundPercent,refundAmount,canCancel,cancellationPolicyExplanation,const DeepCollectionEquality().hash(rules));

@override
String toString() {
  return 'CancellationPreview(bookingId: $bookingId, bookingCode: $bookingCode, status: $status, startTime: $startTime, hoursBeforeStart: $hoursBeforeStart, finalPrice: $finalPrice, refundPercent: $refundPercent, refundAmount: $refundAmount, canCancel: $canCancel, cancellationPolicyExplanation: $cancellationPolicyExplanation, rules: $rules)';
}


}

/// @nodoc
abstract mixin class $CancellationPreviewCopyWith<$Res>  {
  factory $CancellationPreviewCopyWith(CancellationPreview value, $Res Function(CancellationPreview) _then) = _$CancellationPreviewCopyWithImpl;
@useResult
$Res call({
 int bookingId, String bookingCode, BookingStatus status, String? startTime, int hoursBeforeStart, double finalPrice, double refundPercent, double refundAmount, bool canCancel, String? cancellationPolicyExplanation, List<CancellationRuleItem> rules
});




}
/// @nodoc
class _$CancellationPreviewCopyWithImpl<$Res>
    implements $CancellationPreviewCopyWith<$Res> {
  _$CancellationPreviewCopyWithImpl(this._self, this._then);

  final CancellationPreview _self;
  final $Res Function(CancellationPreview) _then;

/// Create a copy of CancellationPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? bookingCode = null,Object? status = null,Object? startTime = freezed,Object? hoursBeforeStart = null,Object? finalPrice = null,Object? refundPercent = null,Object? refundAmount = null,Object? canCancel = null,Object? cancellationPolicyExplanation = freezed,Object? rules = null,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,hoursBeforeStart: null == hoursBeforeStart ? _self.hoursBeforeStart : hoursBeforeStart // ignore: cast_nullable_to_non_nullable
as int,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as double,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,cancellationPolicyExplanation: freezed == cancellationPolicyExplanation ? _self.cancellationPolicyExplanation : cancellationPolicyExplanation // ignore: cast_nullable_to_non_nullable
as String?,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<CancellationRuleItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [CancellationPreview].
extension CancellationPreviewPatterns on CancellationPreview {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancellationPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancellationPreview() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancellationPreview value)  $default,){
final _that = this;
switch (_that) {
case _CancellationPreview():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancellationPreview value)?  $default,){
final _that = this;
switch (_that) {
case _CancellationPreview() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int bookingId,  String bookingCode,  BookingStatus status,  String? startTime,  int hoursBeforeStart,  double finalPrice,  double refundPercent,  double refundAmount,  bool canCancel,  String? cancellationPolicyExplanation,  List<CancellationRuleItem> rules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancellationPreview() when $default != null:
return $default(_that.bookingId,_that.bookingCode,_that.status,_that.startTime,_that.hoursBeforeStart,_that.finalPrice,_that.refundPercent,_that.refundAmount,_that.canCancel,_that.cancellationPolicyExplanation,_that.rules);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int bookingId,  String bookingCode,  BookingStatus status,  String? startTime,  int hoursBeforeStart,  double finalPrice,  double refundPercent,  double refundAmount,  bool canCancel,  String? cancellationPolicyExplanation,  List<CancellationRuleItem> rules)  $default,) {final _that = this;
switch (_that) {
case _CancellationPreview():
return $default(_that.bookingId,_that.bookingCode,_that.status,_that.startTime,_that.hoursBeforeStart,_that.finalPrice,_that.refundPercent,_that.refundAmount,_that.canCancel,_that.cancellationPolicyExplanation,_that.rules);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int bookingId,  String bookingCode,  BookingStatus status,  String? startTime,  int hoursBeforeStart,  double finalPrice,  double refundPercent,  double refundAmount,  bool canCancel,  String? cancellationPolicyExplanation,  List<CancellationRuleItem> rules)?  $default,) {final _that = this;
switch (_that) {
case _CancellationPreview() when $default != null:
return $default(_that.bookingId,_that.bookingCode,_that.status,_that.startTime,_that.hoursBeforeStart,_that.finalPrice,_that.refundPercent,_that.refundAmount,_that.canCancel,_that.cancellationPolicyExplanation,_that.rules);case _:
  return null;

}
}

}

/// @nodoc


class _CancellationPreview implements CancellationPreview {
  const _CancellationPreview({required this.bookingId, required this.bookingCode, required this.status, this.startTime, this.hoursBeforeStart = 0, this.finalPrice = 0, this.refundPercent = 0, this.refundAmount = 0, this.canCancel = false, this.cancellationPolicyExplanation, final  List<CancellationRuleItem> rules = const <CancellationRuleItem>[]}): _rules = rules;
  

@override final  int bookingId;
@override final  String bookingCode;
@override final  BookingStatus status;
@override final  String? startTime;
@override@JsonKey() final  int hoursBeforeStart;
@override@JsonKey() final  double finalPrice;
@override@JsonKey() final  double refundPercent;
@override@JsonKey() final  double refundAmount;
@override@JsonKey() final  bool canCancel;
@override final  String? cancellationPolicyExplanation;
 final  List<CancellationRuleItem> _rules;
@override@JsonKey() List<CancellationRuleItem> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}


/// Create a copy of CancellationPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationPreviewCopyWith<_CancellationPreview> get copyWith => __$CancellationPreviewCopyWithImpl<_CancellationPreview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancellationPreview&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.hoursBeforeStart, hoursBeforeStart) || other.hoursBeforeStart == hoursBeforeStart)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.canCancel, canCancel) || other.canCancel == canCancel)&&(identical(other.cancellationPolicyExplanation, cancellationPolicyExplanation) || other.cancellationPolicyExplanation == cancellationPolicyExplanation)&&const DeepCollectionEquality().equals(other._rules, _rules));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,bookingCode,status,startTime,hoursBeforeStart,finalPrice,refundPercent,refundAmount,canCancel,cancellationPolicyExplanation,const DeepCollectionEquality().hash(_rules));

@override
String toString() {
  return 'CancellationPreview(bookingId: $bookingId, bookingCode: $bookingCode, status: $status, startTime: $startTime, hoursBeforeStart: $hoursBeforeStart, finalPrice: $finalPrice, refundPercent: $refundPercent, refundAmount: $refundAmount, canCancel: $canCancel, cancellationPolicyExplanation: $cancellationPolicyExplanation, rules: $rules)';
}


}

/// @nodoc
abstract mixin class _$CancellationPreviewCopyWith<$Res> implements $CancellationPreviewCopyWith<$Res> {
  factory _$CancellationPreviewCopyWith(_CancellationPreview value, $Res Function(_CancellationPreview) _then) = __$CancellationPreviewCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, String bookingCode, BookingStatus status, String? startTime, int hoursBeforeStart, double finalPrice, double refundPercent, double refundAmount, bool canCancel, String? cancellationPolicyExplanation, List<CancellationRuleItem> rules
});




}
/// @nodoc
class __$CancellationPreviewCopyWithImpl<$Res>
    implements _$CancellationPreviewCopyWith<$Res> {
  __$CancellationPreviewCopyWithImpl(this._self, this._then);

  final _CancellationPreview _self;
  final $Res Function(_CancellationPreview) _then;

/// Create a copy of CancellationPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? bookingCode = null,Object? status = null,Object? startTime = freezed,Object? hoursBeforeStart = null,Object? finalPrice = null,Object? refundPercent = null,Object? refundAmount = null,Object? canCancel = null,Object? cancellationPolicyExplanation = freezed,Object? rules = null,}) {
  return _then(_CancellationPreview(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,hoursBeforeStart: null == hoursBeforeStart ? _self.hoursBeforeStart : hoursBeforeStart // ignore: cast_nullable_to_non_nullable
as int,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as double,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,cancellationPolicyExplanation: freezed == cancellationPolicyExplanation ? _self.cancellationPolicyExplanation : cancellationPolicyExplanation // ignore: cast_nullable_to_non_nullable
as String?,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<CancellationRuleItem>,
  ));
}


}

// dart format on
