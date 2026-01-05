import 'package:flutter/cupertino.dart';

class CustomForm extends StatefulWidget {
  final List<Widget> fields;
  final GlobalKey<FormState> formKey;


  const CustomForm({super.key,
    required this.fields,
    required this.formKey,

  });

  @override
  State<CustomForm> createState() => _CustomFormState();
}

class _CustomFormState extends State<CustomForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
         ...widget.fields.map(
                 (field)=>Padding(padding: EdgeInsets.all(12.0),child: field,
                 ),
         ),
        ],
      ),

    );
  }
}
