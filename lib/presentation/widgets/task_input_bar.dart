import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/layout_constants.dart';
import 'custom_button.dart';
import 'custom_input_field.dart';

class TaskInputBar extends StatefulWidget {
  final ValueChanged<String> onAddTask;

  const TaskInputBar({
    super.key,
    required this.onAddTask,
  });

  @override
  State<TaskInputBar> createState() => _TaskInputBarState();
}

class _TaskInputBarState extends State<TaskInputBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onAddTask(text);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(LayoutConstants.paddingM),
      child: Row(
        children: [
          Expanded(
            child: CustomInputField(
              controller: _controller,
              hintText: AppStrings.addTaskHint,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
            ),
          ),
          const SizedBox(width: LayoutConstants.paddingS),
          CustomButton(
            text: AppStrings.addButton,
            icon: Icons.add,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
