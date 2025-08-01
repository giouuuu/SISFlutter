import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_kit/core/bloc/UI/ui_state_cubit.dart';

class SidebarMenuItem extends StatelessWidget {
  final String itemkey;
  final IconData icon;
  final String title;
  final bool labelVisible;
  final VoidCallback onTap;

  const SidebarMenuItem({
    super.key,
    required this.itemkey,
    required this.icon,
    required this.title,
    required this.labelVisible,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final state = context.watch<UiStateCubit>().state;
    final pageIndicator = state.pageIndicators[itemkey] ?? false;

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color:
                pageIndicator
                    ? themeData.colorScheme.primary
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.centerLeft, // Ensures padding is respected
          child: Container(
            width: double.infinity, // Ensures Row has full width
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                mainAxisAlignment:
                    labelVisible
                        ? MainAxisAlignment.start
                        : MainAxisAlignment
                            .center, // Centers all elements horizontally
                children: [
                  Icon(
                    icon,
                    color:
                        pageIndicator
                            ? themeData.colorScheme.onPrimary
                            : themeData.colorScheme.secondary,
                    size: 30,
                  ),
                  if (labelVisible) ...[
                    const SizedBox(width: 30), // Add spacing
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          title,
                          style: themeData.textTheme.headlineSmall?.copyWith(
                            fontWeight:
                                pageIndicator
                                    ? FontWeight.w700
                                    : FontWeight.w100,
                            color:
                                pageIndicator
                                    ? themeData.colorScheme.onPrimary
                                    : themeData.colorScheme.secondary,
                            fontSize: 20, // Large text, but scales down
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
