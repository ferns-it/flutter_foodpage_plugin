import 'package:flutter/material.dart';
import 'package:flutter_foodpage_plugin/menu_builder/core/utils/helper_utils.dart';
import 'package:flutter_foodpage_plugin/menu_builder/core/utils/responsive_utils.dart';
import 'package:flutter_foodpage_plugin/menu_builder/core/utils/ui_utils.dart';
import 'package:flutter_foodpage_plugin/menu_builder/widgets/custom_rounded_textfield.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../../controllers/dishes/dishes_controller.dart';
import '../../../core/constants/menu_builder_app_colors.dart';

class AddAvailabilitySideSheet extends StatelessWidget {
  const AddAvailabilitySideSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final controller = context.watch<DishesController>();
    final isMobile = ResponsiveUtils.isMobile(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14.0 : 20.0,
        vertical: 24.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // ---------- Header ----------
          Text(
            "Availability",
            style: isMobile ? textTheme.titleMedium : textTheme.titleLarge,
          ),
          const Divider(height: 24.0),
          verticalSpaceSmall,

          // ---------- All days ----------
          ListTileTheme(
            contentPadding: EdgeInsets.zero,
            child: CheckboxListTile(
              value: controller.allDaysEnabled,
              onChanged: controller.onChangeAllDaysEnable,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text("All Days"),
            ),
          ),

          // ---------- Day chips ----------
          if (!controller.allDaysEnabled) ...[
            Wrap(
              runSpacing: 4.0,
              spacing: isMobile ? 8.0 : 10.0,
              children: controller.listOfAvailabilityDays.map((option) {
                final isSelected = controller.checkDaysIsSelected(option);
                return FilterChip(
                  onSelected: (_) => controller.onChangeAvailableDays(option),
                  backgroundColor: Colors.grey.shade200,
                  selectedColor: MenuBuilderColors.kBlue.withOpacity(0.15),
                  side: BorderSide.none,
                  padding: isMobile
                      ? const EdgeInsets.symmetric(
                          horizontal: 6.0, vertical: 8.0)
                      : const EdgeInsets.all(10.0),
                  label: Text(capitalizeFirstLetter(option)),
                  labelStyle: textTheme.bodyLarge!.copyWith(
                    color: isSelected
                        ? MenuBuilderColors.kBlue
                        : Colors.grey.shade800,
                  ),
                  selected: isSelected,
                  checkmarkColor: MenuBuilderColors.kBlue,
                );
              }).toList(),
            ),
          ],
          verticalSpaceSmall,

          // ---------- Info note ----------
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: MenuBuilderColors.kBlue.withOpacity(0.06),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 18,
                  color: MenuBuilderColors.kBlue,
                ),
                horizontalSpaceSmall,
                Expanded(
                  child: Text(
                    "If no time slots are added, the dish availability will match the shop's operating hours.",
                    style: textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          verticalSpaceSmall,

          // ---------- Add slot button ----------
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: controller.addAvailabilityEntries,
              icon: const Icon(Icons.add, size: 20),
              label: const Text("Add time slot"),
              style: TextButton.styleFrom(
                foregroundColor: MenuBuilderColors.kBlue,
              ),
            ),
          ),

          // ---------- Time slots ----------
          Expanded(
            child: ListView.separated(
              itemCount: controller.dishAvailabilityEntries.length,
              itemBuilder: (context, index) {
                final entry = controller.dishAvailabilityEntries[index];

                final startTime = entry.$1;
                final startTimeController = TextEditingController();
                if (startTime != null) {
                  startTimeController.text = formatTimeOfDay(startTime);
                }

                final endTime = entry.$2;
                final endTimeController = TextEditingController();
                if (endTime != null) {
                  endTimeController.text = formatTimeOfDay(endTime);
                }

                final startField = CustomRoundedTextField.topText(
                  topText: "Start Time",
                  hintText: "Pick time",
                  onTapField: () async {
                    final pickedTime = await showTimePicker(
                      context: context,
                      initialTime: startTime ?? TimeOfDay.now(),
                    );
                    if (pickedTime == null) return;
                    final isValid =
                        controller.onStartTimeChange(index, pickedTime);
                    if (!isValid && context.mounted) {
                      Fluttertoast.showToast(
                        msg: "Start time must be earlier than end time.",
                      );
                    }
                  },
                  textEditingController: startTimeController,
                  borderRadius: BorderRadius.circular(4.0),
                  readOnly: true,
                  suffixIcon: const Icon(
                    Icons.schedule,
                    color: MenuBuilderColors.kOrange,
                  ),
                );

                final endField = CustomRoundedTextField.topText(
                  topText: "End Time",
                  hintText: "Pick time",
                  onTapField: () async {
                    final pickedTime = await showTimePicker(
                      context: context,
                      initialTime: endTime ?? TimeOfDay.now(),
                    );
                    if (pickedTime == null) return;
                    final isValid =
                        controller.onEndTimeChange(index, pickedTime);
                    if (!isValid && context.mounted) {
                      Fluttertoast.showToast(
                        msg: "End time must be later than start time.",
                      );
                    }
                  },
                  textEditingController: endTimeController,
                  borderRadius: BorderRadius.circular(4.0),
                  readOnly: true,
                  suffixIcon: const Icon(
                    Icons.schedule,
                    color: MenuBuilderColors.kOrange,
                  ),
                );

                return Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("Slot ${index + 1}",
                              style: textTheme.titleSmall),
                          const Spacer(),
                          if (index != 0)
                            InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () =>
                                  controller.removeAvailabilityEntries(index),
                              child: const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Icon(
                                  Icons.close,
                                  size: 20,
                                  color: MenuBuilderColors.kPrimaryColor,
                                ),
                              ),
                            ),
                        ],
                      ),
                      verticalSpaceSmall,
                      // Mobile: stacked. Desktop: side by side.
                      isMobile
                          ? Column(
                              children: [
                                startField,
                                verticalSpaceSmall,
                                endField,
                              ],
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: startField),
                                horizontalSpaceRegular,
                                Expanded(child: endField),
                              ],
                            ),
                    ],
                  ),
                );
              },
              separatorBuilder: (_, __) => verticalSpaceRegular,
            ),
          ),
        ],
      ),
    );
  }
}
