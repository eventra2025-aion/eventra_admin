import 'package:flutter/material.dart';

class AppStepper extends StatelessWidget {

  final int currentStep;

  final List<String> steps;

  const AppStepper({

    super.key,

    required this.currentStep,

    required this.steps,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      children:
      List.generate(

        steps.length,

            (index) {

          final isActive =
              index <= currentStep;

          return Expanded(

            child: Row(

              children: [

                Container(

                  width: 34,

                  height: 34,

                  decoration: BoxDecoration(

                    color: isActive

                        ? const Color(
                      0xFF4F46E5,
                    )

                        : Colors.grey.shade300,

                    shape:
                    BoxShape.circle,
                  ),

                  alignment:
                  Alignment.center,

                  child: Text(

                    '${index + 1}',

                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                    ),
                  ),
                ),

                if (index !=
                    steps.length - 1)

                  Expanded(

                    child: Container(

                      height: 2,

                      color: isActive

                          ? const Color(
                        0xFF4F46E5,
                      )

                          : Colors
                          .grey
                          .shade300,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}