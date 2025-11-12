import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../navigators/app_navigator.dart';
import '../../../navigators/route_names.dart';
import '../provider/sign_in_provider.dart';

class SignInController {
  final BuildContext _context;
  final WidgetRef _ref;

  SignInController({
    required BuildContext context,
    required WidgetRef ref,
  })
      : _context = context,
        _ref = ref;
}
