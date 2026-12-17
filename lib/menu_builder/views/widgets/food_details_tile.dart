import 'package:flutter/material.dart';
import 'package:flutter_foodpage_plugin/menu_builder/core/constants/menu_builder_app_colors.dart';
import 'package:flutter_foodpage_plugin/menu_builder/core/utils/helper_utils.dart';
import 'package:flutter_foodpage_plugin/menu_builder/models/dishes/dish_collection_model.dart';

import '../../core/utils/ui_utils.dart';

class FoodDetailsTile extends StatelessWidget {
  const FoodDetailsTile({super.key, required this.dish, this.showImage = true});

  final DishDetails dish;
  final bool showImage;

  static const _placeHolder =
      'https://theme-assets.getbento.com/sensei/e439fc7.sensei/assets/images/catering-item-placeholder-704x520.png';

  static const _greyscale = ColorFilter.matrix(<double>[
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ]);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final disabled = !dish.active || dish.isTempDisabled;

    final image = ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: ColorFiltered(
        colorFilter: disabled
            ? _greyscale
            : const ColorFilter.mode(Colors.transparent, BlendMode.multiply),
        child: Image.network(
          dish.photo,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder: (context, _, __) => Image.network(
            _placeHolder,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );

    final name = Text(
      dish.name,
      style: textTheme.titleMedium,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );

    final description = Text(
      removeHtmlTags(dish.description),
      style: textTheme.bodyMedium!.copyWith(color: Colors.grey.shade500),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );

    final price = Text(
      dish.price,
      style: textTheme.titleMedium!.copyWith(
        color: disabled ? Colors.grey : MenuBuilderColors.kPrimaryColor,
      ),
    );

    return Opacity(
      opacity: disabled ? 0.6 : 1,
      child: Card(
        elevation: disabled ? 0 : 3,
        shadowColor: Colors.grey.withOpacity(0.3),
        color: disabled ? Colors.grey.shade300 : null,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 280;

              // Narrow tile: stack everything vertically
              if (compact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (showImage) ...[image, horizontalSpaceRegular],
                        Expanded(child: name),
                      ],
                    ),
                    verticalSpaceTiny,
                    description,
                    verticalSpaceTiny,
                    price,
                  ],
                );
              }

              // Wide tile: image | name + description | price
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showImage) ...[image, horizontalSpaceRegular],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [name, verticalSpaceTiny, description],
                    ),
                  ),
                  horizontalSpaceRegular,
                  price,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
