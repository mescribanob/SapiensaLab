import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Índice de la pestaña activa en el bottom nav del MainShell.
class CurrentTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void set(int index) => state = index;
}

final currentTabProvider = NotifierProvider<CurrentTabNotifier, int>(CurrentTabNotifier.new);
