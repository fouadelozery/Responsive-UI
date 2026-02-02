import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/custom_button.dart';
import 'package:responsive_ui/views/widgets/text_button_quick.dart';
import 'package:responsive_ui/views/widgets/title_text_field.dart';

class QuickInvokeForm extends StatelessWidget {
  const QuickInvokeForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16), // optional for spacing
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TitleTextField(
                  text: "Customer name",
                  hintText: "Enter customer name",
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: TitleTextField(
                  text: "Customer name",
                  hintText: "Enter customer name",
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: TitleTextField(
                  text: "Customer name",
                  hintText: "Enter customer name",
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: TitleTextField(
                  text: "Customer name",
                  hintText: "Enter customer name",
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: TextButtonQuick()),
              SizedBox(width: 24),
              Expanded(child: CustomButton()),
            ],
          ),
        ],
      ),
    );
  }
}
