import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_kit/core/bloc/UI/ui_state_cubit.dart';
import 'package:flutter_kit/core/helperFunctions/sidebar_model.dart';
import 'package:flutter_kit/core/pages/widget/custom_divider.dart';
import 'package:flutter_kit/core/pages/widget/sidebar_tile.dart';
import 'package:flutter_kit/features/auth/presentation/auth/auth_cubit.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LayoutPage extends StatefulWidget {
  final Widget child;
  const LayoutPage({super.key, required this.child});

  @override
  State<LayoutPage> createState() => _LayoutPageState();
}

class _LayoutPageState extends State<LayoutPage> {
  final GlobalKey avatarKey = GlobalKey();
  void _onDestinationSelected(
    BuildContext context,
    String route,
    List<String> indicators,
  ) {
    context.go(route);
    context.read<UiStateCubit>().pageIndicator(indicators);
  }

  void _showMenu(BuildContext context) {
    final themeData = Theme.of(context);
    final RenderBox renderBox =
        avatarKey.currentContext!.findRenderObject() as RenderBox;
    final Offset position = renderBox.localToGlobal(Offset.zero);

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        270, // Move slightly left
        position.dy + 500, // Position below avatar
        720, // Maintain menu width
        0,
      ),
      items: [
        PopupMenuItem(
          value: 'profile',
          child: Text('Profile', style: themeData.textTheme.labelLarge),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Text('Logout', style: themeData.textTheme.labelMedium),
        ),
      ],
    ).then((value) {
      if (value == 'profile') {
        // Navigate to Profile Page
      } else if (value == 'logout') {
        // ignore: use_build_context_synchronously
        // context.read<AuthCubit>().logOut();
      }
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final uiState = context.watch<UiStateCubit>().state;
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        // if (state is AuthLogoutState) {
        //   context.go('/login');
        // }
      },
      // buildWhen: (previous, current) {
      //   return current is! VerifyInternetConnectionState;
      // },
      builder: (context, state) {
        if (state is AuthStarterKitSuccess) {
          return Scaffold(
            body: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  /// 🟡 SIDEBAR WITH EXPANSION PANEL
                  AnimatedContainer(
                    color: themeData.colorScheme.secondaryContainer,
                    width: uiState.isCollapsed ? 80 : 250,
                    duration: const Duration(milliseconds: 200),
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    context
                                        .read<UiStateCubit>()
                                        .toggleSidebar();
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        uiState.labelVisible
                                            ? MainAxisAlignment.spaceEvenly
                                            : MainAxisAlignment.center,
                                    children: [
                                      FlutterLogo(size: 40),
                                      Visibility(
                                        visible: uiState.labelVisible,
                                        child: Flexible(
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              'VEnterprise',
                                              style: Theme.of(
                                                context,
                                              ).textTheme.titleLarge!.copyWith(
                                                fontSize: 300,
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    Theme.of(
                                                      context,
                                                    ).colorScheme.primary,
                                              ),
                                              // themeData.textTheme.displayLarge,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            CustomPaint(
                              size: Size(
                                double.infinity,
                                2,
                              ), // Adjust height as needed
                              painter: DashedBorderPainter(
                                color:
                                    themeData
                                        .colorScheme
                                        .secondary, // Your border color
                                strokeWidth: 2, // Thickness of the dashed line
                                dashWidth: 10, // Length of each dash
                                dashSpace: 5, // Space between dashes
                                borderRadius: 20, // Make the corners rounded
                              ),
                            ),

                            SizedBox(height: 5),
                            Expanded(
                              child: ListView.builder(
                                itemCount: sidebarItems.length,
                                itemBuilder: (context, index) {
                                  final selectedItem = sidebarItems[index];
                                  return SidebarMenuItem(
                                    icon: selectedItem.icon,
                                    title: selectedItem.title,
                                    itemkey: selectedItem.key,
                                    labelVisible: uiState.labelVisible,
                                    //  labelVisible: index/2 == 0 ? true : false,
                                    onTap:
                                        () => _onDestinationSelected(
                                          context,
                                          "/${selectedItem.key}",
                                          [selectedItem.key],
                                        ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            key: avatarKey,
                            onTap: () {
                              if (uiState.isCollapsed) {
                                context.read<UiStateCubit>().toggleSidebar();
                              }
                              _showMenu(context);
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: themeData.colorScheme.surfaceTint,
                                  borderRadius: BorderRadius.circular(80),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Row(
                                    mainAxisSize:
                                        uiState.labelVisible
                                            ? MainAxisSize.max
                                            : MainAxisSize
                                                .min, // Ensures it only takes necessary space
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Stack(
                                        children: [
                                          CircleAvatar(
                                            radius: 25,
                                            backgroundColor: Colors.white,
                                            child: Text(
                                              'G',
                                              style: TextStyle(
                                                fontSize: 24,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                          BlocBuilder<AuthCubit, AuthState>(
                                            builder: (context, state) {
                                              Color statusColor = Colors.grey;
                                              return Positioned(
                                                bottom: -1,
                                                right: 1,
                                                child: Container(
                                                  width: 20,
                                                  height: 20,
                                                  decoration: BoxDecoration(
                                                    color: statusColor,
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color: Colors.white,
                                                      width: 2,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: uiState.labelVisible ? 8 : 0,
                                      ),
                                      if (uiState.labelVisible)
                                        Row(
                                          children: [
                                            Column(
                                              mainAxisSize:
                                                  MainAxisSize
                                                      .min, // Ensures it only takes necessary space
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Giou K',
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                        Theme.of(
                                                          context,
                                                        ).colorScheme.surface,
                                                  ),
                                                ),
                                                Text(
                                                  'gioukeannu@gmail.com',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color:
                                                        Theme.of(
                                                          context,
                                                        ).colorScheme.surface,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(width: 10),
                                            GestureDetector(
                                              onTap: () {
                                                context.go('/login');
                                              },
                                              child: Icon(
                                                LucideIcons.logOut,
                                                size: 30,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// 🟢 MAIN CONTENT
                  Expanded(child: widget.child),
                ],
              ),
            ),
          );
        } else if (state is AuthInitial) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/login');
          });
        }
        return SizedBox();
      },
    );
  }
}
