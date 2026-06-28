import 'package:flutter/material.dart';

class AddHabitDialog extends StatefulWidget {

  final Function(
      String,
      String,
      String,
      ) add;

  const AddHabitDialog({

    super.key,

    required this.add,

  });

  @override
  State<AddHabitDialog> createState() =>
      _AddHabitDialogState();
}

class _AddHabitDialogState
    extends State<AddHabitDialog> {

  final title =
  TextEditingController();

  final description =
  TextEditingController();

  String category =
      "General";

  final categories = [

    "General",

    "Health",

    "Fitness",

    "Study",

    "Work",

    "Personal",

  ];

  void submit() {

    if (title.text.trim().isEmpty) {
      return;
    }

    widget.add(

      title.text.trim(),

      description.text.trim(),

      category,

    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Dialog(

      shape:

      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(
          35,
        ),

      ),

      child:

      Padding(

        padding:
        const EdgeInsets.all(
          24,
        ),

        child:

        SingleChildScrollView(

          child:

          Column(

            children: [

              const Text(

                "Create Habit",

                style:
                TextStyle(

                  fontSize: 26,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),

              const SizedBox(
                height: 24,
              ),

              TextField(

                controller:
                title,

                decoration:

                const InputDecoration(

                  labelText:
                  "Habit",

                ),

              ),

              const SizedBox(
                height: 18,
              ),

              TextField(

                controller:
                description,

                maxLines: 3,

                decoration:

                const InputDecoration(

                  labelText:
                  "Description",

                ),

              ),

              const SizedBox(
                height: 18,
              ),

              DropdownButtonFormField(

                value:
                category,

                decoration:

                const InputDecoration(

                  labelText:
                  "Category",

                ),

                items:

                categories

                    .map(

                      (e) {

                    return DropdownMenuItem(

                      value: e,

                      child:
                      Text(e),

                    );

                  },

                )

                    .toList(),

                onChanged:
                    (v) {

                  setState(() {

                    category =
                    v!;

                  });

                },

              ),

              const SizedBox(
                height: 26,
              ),

              SizedBox(

                width:
                double.infinity,

                child:

                ElevatedButton(

                  onPressed:
                  submit,

                  child:

                  const Text(
                    "Add Habit",
                  ),

                ),

              )

            ],

          ),

        ),

      ),

    );
  }

  @override
  void dispose() {

    title.dispose();

    description.dispose();

    super.dispose();
  }
}