import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_kit/core/bloc/UI/ui_state_cubit.dart';
import 'package:flutter_kit/core/utils/appcolors.dart';

class SidebarItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  final String itemKey;

  const SidebarItem({
    super.key,
    required this.title,
    required this.icon,
    required this.children,
    required this.itemKey,
  });

  @override
  Widget build(BuildContext context) {
    final state = context.watch<UiStateCubit>().state;
    final isExpanded = state.expandedItems[itemKey] ?? false;
    final pageIndicator = state.pageIndicators[itemKey] ?? false;
    // final bool isSelected =
    //     isExpanded; // You can modify this condition if needed

    return Container(
      // color: Theme.of(context).colorScheme.error,
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              context.read<UiStateCubit>().toggleExpansion(itemKey);
            },
            child: Padding(
              padding: EdgeInsets.only(
                left: !state.labelVisible ? 8 : 20.0,
                top: 8.0,
                bottom: 8.0,
              ),
              child: CustomSidebarTile(
                state: state,
                icon: icon,
                title: title,
                isSelected: pageIndicator,
              ),
            ),
          ),
          // Expandable Children
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child:
                isExpanded
                    ? Padding(
                      padding: const EdgeInsets.only(left: 15.0),
                      child: Column(children: children),
                    )
                    : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class CustomSidebarTile extends StatelessWidget {
  const CustomSidebarTile({
    super.key,
    required this.state,
    required this.icon,
    required this.title,
    required this.isSelected,
  });

  final UiStateState state;
  final IconData icon;
  final String title;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: state.labelVisible ? 0 : 12.0),
      child: Row(
        mainAxisAlignment:
            state.labelVisible
                ? MainAxisAlignment.start
                : MainAxisAlignment.spaceBetween,
        children: [
          // Sidebar Icon
          Icon(icon, size: 30),

          // Spacer to separate icon and text
          ...state.labelVisible
              ? [
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    title,
                    style: themeData.textTheme.labelSmall!.copyWith(
                      color:
                          isSelected
                              ? themeData.colorScheme.secondary
                              : Colors.black,
                    ),
                  ),
                ),

                const Spacer(), // Pushes the indicator to the right
              ]
              : [],

          // Sidebar Indicator (Right-Side)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 4, // Indicator width
            height: 40, // Match sidebar item height
            decoration: BoxDecoration(
              color:
                  isSelected
                      ? themeData.colorScheme.secondary
                      : Colors.transparent, // Highlight color when selected
              borderRadius: BorderRadius.circular(0),
            ),
          ),
        ],
      ),
    );
  }
}
