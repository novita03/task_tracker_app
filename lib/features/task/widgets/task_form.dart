import 'package:flutter/material.dart';

class TaskForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final bool isLoading;
  final String buttonText;
  final VoidCallback onSubmit;
  final VoidCallback? onCancel;

  const TaskForm({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.descriptionController,
    required this.isLoading,
    required this.buttonText,
    required this.onSubmit,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildTitleField(),
            const SizedBox(height: 24),
            _buildDescriptionField(),
            const SizedBox(height: 40),
            _buildSubmitButton(),
            const SizedBox(height: 16),
            _buildCancelButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleField() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const Text(
          'Title',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        TextFormField(
          controller: titleController,

          decoration: InputDecoration(
            hintText: 'Task title',
            border:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(
                16,
              ),
            ),
          ),

          validator: (value) {
            if (value == null ||
                value.trim().isEmpty) {
              return 'Title is required';
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const Text(
          'Description',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        TextFormField(
          controller:
              descriptionController,
          maxLines: 8,

          decoration: InputDecoration(
            hintText:
                'Task description',

            alignLabelWithHint:
                true,

            border:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(
                16,
              ),
            ),
          ),

          validator: (value) {
            if (value == null ||
                value.trim().isEmpty) {
              return 'Description is required';
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton.icon(
        onPressed:
            isLoading ? null : onSubmit,

        icon: isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child:
                    CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              )
            : const Icon(Icons.save),

        label: Text(buttonText),
      ),
    );
  }

  Widget _buildCancelButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onCancel,
        child: const Text('Cancel'),
      ),
    );
  }
}