import 'package:flutter/material.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/ui/widgets/step_progress_indicator.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class SectionCard extends StatelessWidget {
  final int currentIndex;
  final List<ItemModel> totalSections;
  final Widget content;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const SectionCard({super.key,
    required this.currentIndex,
    required this.totalSections,
    required this.content,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [

            SizedBox(
              height: 80,
              child: StepProgressIndicator(
                currentStep: currentIndex,
                totalSteps: totalSections,
              ),
            ),

            SizedBox(height: 8),
            Expanded(
              child: AnimatedContainer(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(text: TextSpan(
                      children: [
                        TextSpan(
                          text:totalSections[currentIndex].title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kBlackColor,
                          ),
                        ),
                        if(totalSections[currentIndex].subtitle.isNotEmpty)
                        TextSpan(
                          text: ' (${totalSections[currentIndex].subtitle})',
                          style: TextStyle(
                            color: kTextHintColor,
                          ),
                        )
                      ],
                    )),
                    Divider(),
                    SizedBox(height: 12),
                    Expanded(child: SingleChildScrollView(child: content)),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),
            /// Navigation Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentIndex > 0 ?
                  ElevatedButton(
                    onPressed: onBack,
                    child: Text("Previous", style: TextStyle(color: kBlackColor),),
                  ) : SizedBox(),
                ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: Text(currentIndex==totalSections.length-1 ? "Submit" : "Save & Next", style: TextStyle(color: kWhiteColor)),
                ),
              ],
            ),
          ],
        ),
    );
  }

}
