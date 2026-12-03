import 'package:core/module.dart';
import 'package:feature_auth/feature_auth.dart';
import 'package:feature_booking/feature_booking.dart';
import 'package:feature_engagement/feature_engagement.dart';
import 'package:feature_payment/feature_payment.dart';
import 'package:feature_profile/feature_profile.dart';
import 'package:feature_workspaces/feature_workspaces.dart';

/// Thêm hay bớt một tính năng = thêm hay bớt một dòng ở đây (kèm dependency trong pubspec).
const List<FeatureModule> modules = [
  AuthModule(),
  ProfileModule(),
  WorkspacesModule(),
  BookingModule(),
  PaymentModule(),
  EngagementModule(),
];
