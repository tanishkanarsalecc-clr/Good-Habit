import 'package:flutter/material.dart';

class SearchBox extends StatelessWidget {

  final Function(String)
  onChange;

  const SearchBox({

    super.key,

    required this.onChange,

  });

  @override
  Widget build(
      BuildContext context) {

    return TextField(

      onChanged:
      onChange,

      decoration:

      InputDecoration(

        hintText:
        "Search habits",

        prefixIcon:

        const Icon(
          Icons.search,
        ),

        filled:
        true,

        fillColor:

        Colors.white
            .withOpacity(.08),

        border:

        OutlineInputBorder(

          borderRadius:

          BorderRadius.circular(
            30,
          ),

          borderSide:
          BorderSide.none,

        ),

      ),

    );
  }
}