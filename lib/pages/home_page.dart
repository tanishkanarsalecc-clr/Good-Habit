import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../storage.dart';

import '../widgets/app_bar_widget.dart';
import '../widgets/background_widget.dart';
import '../widgets/motivation_card.dart';
import '../widgets/progress_card.dart';
import '../widgets/search_box.dart';
import '../widgets/add_habit_dialog.dart';
import '../widgets/habit_tile.dart';
import '../widgets/empty_widget.dart';
import '../widgets/stats_card.dart';
import '../widgets/bottom_buttons.dart';
import '../widgets/fade_animation.dart';
import '../widgets/calendar_card.dart';

class HomePage extends StatefulWidget {
  final Storage storage;

  const HomePage({
    super.key,
    required this.storage,
  });

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  String search = "";

  void openAdd() {
    showDialog(
      context: context,

      builder: (_) {
        return AddHabitDialog(

          add: (
              title,
              description,
              category,
              ) {

            widget.storage.addHabit(
              title,
              description,
              category,
            );

            setState(() {});
          },
        );
      },
    );
  }

  @override
  Widget build(
      BuildContext context,
      ) {

    return ChangeNotifierProvider.value(

      value:
      widget.storage,

      child:
      Scaffold(

        extendBody: true,

        floatingActionButtonLocation:
        FloatingActionButtonLocation
            .centerFloat,

        floatingActionButton:

        BottomButtons(
          add: openAdd,
        ),

        body:

        Stack(
          children: [

            // HOME IMAGE
            Positioned.fill(
              child: Image.asset(
                "assets/images/home.jpg",

                fit:
                BoxFit.cover,

                errorBuilder:
                    (
                    context,
                    error,
                    stack,
                    ) {
                  return Container(
                    decoration:
                    const BoxDecoration(
                      gradient:
                      LinearGradient(
                        colors: [
                          Color(
                              0xff183A2D),
                          Color(
                              0xff1F5F45),
                        ],
                        begin:
                        Alignment
                            .topCenter,
                        end:
                        Alignment
                            .bottomCenter,
                      ),
                    ),
                  );
                },
              ),
            ),

            Positioned.fill(
              child: Container(
                color:
                Colors.black
                    .withValues(
                  alpha:
                  0.15,
                ),
              ),
            ),

            BackgroundWidget(

              child:

              SafeArea(

                child:

                Consumer<
                    Storage>(

                  builder:
                      (
                      context,
                      data,
                      child,
                      ) {

                    final habits =
                    data.habits
                        .where(
                          (
                          habit,
                          ) {

                        return habit
                            .title
                            .toLowerCase()
                            .contains(
                          search
                              .toLowerCase(),
                        );
                      },
                    )
                        .toList();

                    return FadeAnimation(

                      child:

                      Padding(

                        padding:
                        const EdgeInsets
                            .all(
                          18,
                        ),

                        child:

                        SingleChildScrollView(

                          physics:
                          const BouncingScrollPhysics(),

                          child:

                          Column(

                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [

                              const AppBarWidget(),

                              const SizedBox(
                                height:
                                12,
                              ),

                              const MotivationCard(),

                              const SizedBox(
                                height:
                                18,
                              ),

                              ProgressCard(
                                completed:
                                data.completedCount(),

                                total:
                                data.habits.length,
                              ),

                              const SizedBox(
                                height:
                                20,
                              ),

                              StatsCard(
                                count:
                                data.habits.length,

                                streak:
                                data.habits.fold(
                                  0,
                                      (
                                      total,
                                      habit,
                                      ) =>
                                  total +
                                      habit.streak,
                                ),
                              ),

                              const SizedBox(
                                height:
                                20,
                              ),

                              CalendarCard(
                                days:
                                data.habits
                                    .map(
                                      (
                                      habit,
                                      ) =>
                                  habit.lastCompleted,
                                )
                                    .where(
                                      (
                                      date,
                                      ) =>
                                  date.isNotEmpty,
                                )
                                    .toList(),
                              ),

                              const SizedBox(
                                height:
                                18,
                              ),

                              SearchBox(

                                onChange:
                                    (
                                    value,
                                    ) {

                                  setState(
                                        () {

                                      search =
                                          value;
                                    },
                                  );
                                },
                              ),

                              const SizedBox(
                                height:
                                20,
                              ),

                              SizedBox(

                                height:
                                430,

                                child:

                                habits
                                    .isEmpty

                                    ? const EmptyWidget()

                                    : ListView
                                    .builder(

                                  physics:
                                  const BouncingScrollPhysics(),

                                  itemCount:
                                  habits.length,

                                  itemBuilder:
                                      (
                                      context,
                                      index,
                                      ) {

                                    final habit =
                                    habits[
                                    index];

                                    return HabitTile(

                                      habit:
                                      habit,

                                      toggle:
                                          () {

                                        data.toggleHabit(
                                          habit.id,
                                        );
                                      },

                                      delete:
                                          () {

                                        data.deleteHabit(
                                          habit.id,
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(
                                height:
                                120,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}