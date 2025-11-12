import 'package:flutter_riverpod/legacy.dart';

final rememberPasswordProvider = StateProvider.autoDispose<bool>((ref) => false);

final loginPasswordObscureText = StateProvider.autoDispose<bool>((ref) => true);