import 'package:flutter_riverpod/flutter_riverpod.dart';

class OpenDrawerRequest extends Notifier<bool> {
  @override
  bool build() => false;

  void request() => state = true;
  void clear() => state = false;
}

final openDrawerRequestProvider = NotifierProvider<OpenDrawerRequest, bool>(
  OpenDrawerRequest.new,
);
