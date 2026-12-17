import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_foodpage_plugin/menu_builder/controllers/auth/auth_controller.dart';
import 'package:flutter_foodpage_plugin/menu_builder/controllers/core/menu_builder_dependency_registrar.dart';
import 'package:flutter_foodpage_plugin/menu_builder/controllers/shop/shop_controller.dart';
import 'package:flutter_foodpage_plugin/menu_builder/core/utils/responsive_utils.dart';
import 'package:flutter_foodpage_plugin/menu_builder/views/common/side_menu/mobile_bottom_nav.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/menu_builder_theme.dart';
import '../../../core/utils/ui_utils.dart';
import '../header/header_widget.dart';
import '../side_menu/side_menu_widget.dart';

class BaseRootWidget extends StatefulWidget {
  const BaseRootWidget({
    super.key,
    required this.child,
    this.endDrawer,
  });

  final Widget child;
  final Widget? endDrawer;

  @override
  State<BaseRootWidget> createState() => _BaseRootWidgetState();
}

class _BaseRootWidgetState extends State<BaseRootWidget> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      MenuBuilderDependencyRegistrar.initializeAllProviders(context);
    });
    super.initState();
  }

  PreferredSizeWidget _buildMobileAppBar(BuildContext context) {
    final builderConfig = context.watch<AuthController>().builderConfig;
    final shopName = context.watch<ShopController>().shopDetails?.shopName;

    return AppBar(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      automaticallyImplyLeading: false,
      leading: builderConfig != null
          ? IconButton(
              tooltip: "Back To ${builderConfig.applicationName}",
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            )
          : null,
      titleSpacing: builderConfig != null ? 0 : 16,
      title: Text(
        shopName ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: Colors.grey.shade300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveUtils.isMobile(context);
    final builderConfig = context.watch<AuthController>().builderConfig;
    return Theme(
      data: menuBuilderTheme(context),
      child: Scaffold(
        appBar: isMobile ? _buildMobileAppBar(context) : null,
        endDrawer: widget.endDrawer,
        endDrawerEnableOpenDragGesture: false,
        bottomNavigationBar: isMobile ? const MobileBottomNav() : null,
        body: SafeArea(
          top: !isMobile, // the AppBar handles the top inset on mobile
          child: isMobile
              ? Column(
                  children: <Widget>[
                    widget.child,
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const SideMenuWidget(),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          builderConfig?.header == true
                              ? HeaderWidget()
                              : SizedBox.shrink(),
                          verticalSpaceRegular,
                          widget.child,
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
