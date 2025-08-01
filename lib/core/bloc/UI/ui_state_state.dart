part of 'ui_state_cubit.dart';

class UiStateState extends Equatable {
  final bool isCollapsed;
  final bool labelVisible;

  final Map<String, bool> expandedItems;
  final Map<String, bool> pageIndicators;

  const UiStateState({
    required this.pageIndicators,
    required this.isCollapsed,
    required this.labelVisible,
    required this.expandedItems,
  });

  UiStateState copyWith({
    bool? isCollapsed,
    bool? labelVisible,
    Map<String, bool>? expandedItems,
    Map<String, bool>? pageIndicators,
  }) {
    return UiStateState(
      pageIndicators: pageIndicators ?? this.pageIndicators,
      isCollapsed: isCollapsed ?? this.isCollapsed,
      labelVisible: labelVisible ?? this.labelVisible,
      expandedItems: expandedItems ?? this.expandedItems,
    );
  }

  @override
  List<Object?> get props => [
    isCollapsed,
    expandedItems,
    labelVisible,
    pageIndicators,
  ];
}
