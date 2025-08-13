import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/sync_metadata_screen_controller.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:rsu_mobile/ui/widgets/general_button.dart';
import 'package:rsu_mobile/utils/colors.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class SyncMetaDataScreen extends GetView<SyncMetaDataScreenController> {
  const SyncMetaDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      onWillPop: controller.onBackPressed,
      className: runtimeType.toString(),
      screenName: "Sync Meta Data",
      hideBottomNavbar: true,
      hideAppbar: true,
      scaffoldKey: controller.syncMetaDataScaffoldKey,
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Column(
              children: [
                Text(
                  'Download Location Data from Server',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: kTextColor.withAlpha(200),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                for (int i = 0; i < controller.syncLocationItems.length; i++)
                  customTile(
                    title:
                        'Sync ${controller.syncLocationItems[i].title.name.replaceAll('localCouncil', 'Union Council').capitalize}',
                    onTap: () => controller
                        .syncLocationData(controller.syncLocationItems[i]),
                    isSyncCompleted:
                        controller.syncLocationItems[i].isCompleted,
                    isSyncing: controller.syncLocationItems[i].isSyncing,
                    enabled: controller.isLocationEnable[i],
                    icon: controller.syncLocationItems[i].icon,
                    progress: controller.syncLocationItems[i].progress,
                    length: controller.syncLocationItems[i].length,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Obx(
              () => GeneralButton(
                height: 50,
                color: controller.isButtonEnable.value
                    ? kPrimaryColor
                    : kGreyColor,
                onPressed: controller.navigateToHomeScreen,
                text: 'Continue',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customTile(
      {required String title,
      required VoidCallback onTap,
      VoidCallback? onForceSync,
      required RxBool isSyncing,
      required RxBool isSyncCompleted,
      required RxDouble progress,
      required RxInt length,
      required String icon,
      required RxBool enabled}) {
    return Obx(
      () => GestureDetector(
        onTap: (!isSyncCompleted.value &&
                (enabled.value || controller.isFirstTimeSyncing.isFalse))
            ? onTap
            : onForceSync,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.only(right: 12, top: 20, bottom: 20),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        width: 38,
                        height: 38,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: (isSyncCompleted.value
                                  ? kPrimaryColor
                                  : kPrimaryYellowColor)
                              .withAlpha(40), //0xFFfef6e2
                          border: Border.all(
                              color: isSyncCompleted.value
                                  ? kPrimaryColor
                                  : kPrimaryYellowColor,
                              width: 1.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: icon.isNotEmpty
                            ? Image.asset(icon,
                                width: 20,
                                height: 20,
                                color: isSyncCompleted.value
                                    ? kPrimaryColor
                                    : kPrimaryYellowColor)
                            : Center(
                                child: Icon(
                                  Icons.location_on_outlined,
                                  color: isSyncCompleted.value
                                      ? kPrimaryColor
                                      : kPrimaryYellowColor,
                                ),
                              ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              title,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: kTextColor.withAlpha(200),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Obx(
                              () => Stack(
                                children: [
                                  LinearProgressIndicator(
                                    value: (length > 0)
                                        ? (progress.value /
                                            length.value.toDouble())
                                        : 0.0,
                                    minHeight: 16,
                                    color: kPrimaryColor,
                                    backgroundColor: isSyncCompleted.value
                                        ? kPrimaryColor
                                        : kPrimaryColor.withAlpha(50),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  Positioned.fill(
                                    child: Center(
                                      child: Text(
                                        length.value > 0 && progress > 0
                                            ? "${((progress.value.toInt() / length.value) * 100).toInt()} %"
                                            : isSyncCompleted.value
                                                ? "100 %"
                                                : length.value > 0
                                                    ? "${length.value} Fetching Records..."
                                                    : "",
                                        style: TextStyle(
                                          color: progress.value > 0 ||
                                                  isSyncCompleted.value
                                              ? kWhiteColor
                                              : kGreyColor,
                                          fontSize: 10,
                                          shadows: [
                                            Shadow(
                                              color: kTextColor.withAlpha(100),
                                              blurRadius: 2,
                                              offset: const Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: isSyncCompleted.value
                                ? kPrimaryColor
                                : enabled.value ||
                                        controller.isFirstTimeSyncing.isFalse
                                    ? kPrimaryYellowColor
                                    : kGreyColor,
                            child: isSyncing.value
                                ? const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: CircularProgressIndicator(
                                      color: kWhiteColor,
                                    ),
                                  )
                                : !isSyncCompleted.value
                                    ? const Icon(
                                        Icons.sync,
                                        color: kWhiteColor,
                                        // weight:12,
                                        size: 32,
                                      )
                                    : const Icon(
                                        CupertinoIcons.checkmark_alt,
                                        color: kWhiteColor,
                                        // weight: 12,
                                        size: 32,
                                      ),
                          ),
                          const SizedBox(height: 5),
                          Obx(() => Text(
                              progress.value.toInt() == 0
                                  ? ''
                                  : '${progress.value.toInt()}/${length.value}',
                              style: const TextStyle(
                                  fontSize: 11, color: kTextLabelGreyColor))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
