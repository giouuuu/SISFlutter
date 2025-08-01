import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'ui_state_state.dart';

class UiStateCubit extends Cubit<UiStateState> {
  UiStateCubit()
    : super(
        UiStateState(
          isCollapsed: false,
          expandedItems: {},
          labelVisible: true,
          pageIndicators: {},
        ),
      );

  void toggleSidebar() {
    if (state.isCollapsed) {
      // Expanding sidebar
      emit(state.copyWith(isCollapsed: false));

      // Delay before showing labels
      Future.delayed(const Duration(milliseconds: 200), () {
        emit(state.copyWith(labelVisible: true));
      });
    } else {
      final collapsedItems = Map<String, bool>.from(state.expandedItems);
      collapsedItems.updateAll((key, value) => false);
      emit(
        state.copyWith(
          isCollapsed: true,
          labelVisible: false,
          expandedItems: collapsedItems,
        ),
      );
    }
  }

  void toggleExpansion(String key) {
    final newExpandedItems = Map<String, bool>.from(state.expandedItems);
    newExpandedItems[key] = !(newExpandedItems[key] ?? false);

    emit(state.copyWith(expandedItems: newExpandedItems, isCollapsed: false));
    Future.delayed(const Duration(milliseconds: 200), () {
      emit(state.copyWith(labelVisible: true));
    });
  }

  void pageIndicator(List<String> key) {
    print("Key: $key");

    // Step 1: Create a new map and set all values to false
    final newPageIndicator = Map<String, bool>.from(state.pageIndicators);
    newPageIndicator.updateAll((k, v) => false);

    // Step 2: Update only the given keys to true
    for (var e in key) {
      newPageIndicator[e] = true;
    }

    print("Updated PageIndicator: $newPageIndicator");

    // Step 3: Emit the updated state
    emit(state.copyWith(pageIndicators: newPageIndicator));
  }
}
