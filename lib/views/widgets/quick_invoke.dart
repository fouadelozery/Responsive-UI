import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/quick_invoke_form.dart';
import 'package:responsive_ui/views/widgets/quick_invoke_header.dart';
import 'package:responsive_ui/views/widgets/quick_invoke_list_view.dart';

class QuickInvoke extends StatelessWidget {
  const QuickInvoke({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// ثابت
            QuickInvokeHeader(),

            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  " Latest Transaction",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 8),

            /// ✅ الجزء اللي ممكن يطوّل
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    QuickInvokeListView(),
                    Divider(height: 28, endIndent: 24, indent: 24),
                    QuickInvokeForm(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
