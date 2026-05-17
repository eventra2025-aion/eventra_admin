import 'package:flutter/material.dart';

class AppTimeline extends StatelessWidget {

  final List<String> events;

  const AppTimeline({

    super.key,

    required this.events,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children:
      List.generate(

        events.length,

            (index) {

          return Row(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Column(

                children: [

                  Container(

                    width: 14,

                    height: 14,

                    decoration:
                    const BoxDecoration(

                      color:
                      Colors.deepPurple,

                      shape:
                      BoxShape.circle,
                    ),
                  ),

                  if (index !=
                      events.length - 1)

                    Container(

                      width: 2,

                      height: 50,

                      color:
                      Colors.grey
                          .shade300,
                    ),
                ],
              ),

              const SizedBox(width: 14),

              Expanded(

                child: Padding(

                  padding:
                  const EdgeInsets.only(
                    bottom: 30,
                  ),

                  child: Text(

                    events[index],

                    style:
                    const TextStyle(

                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}