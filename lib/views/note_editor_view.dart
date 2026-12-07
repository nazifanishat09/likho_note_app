import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/note_controller.dart';
import '../config/app_config.dart';
import '../models/note_model.dart';
import '../widgets/custom_text_widget.dart';

class NoteEditorView extends StatefulWidget {
  const NoteEditorView({super.key, this.note});

  final NoteModel? note;

  @override
  State<NoteEditorView> createState() => _NoteEditorViewState();
}

class _NoteEditorViewState extends State<NoteEditorView> {
  late final TextEditingController title;
  late final TextEditingController content;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.note?.title);
    content = TextEditingController(text: widget.note?.content);
  }

  @override
  void dispose() {
    title.dispose();
    content.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    if (saving) return;
    if (title.text.trim().isEmpty && content.text.trim().isEmpty) {
      Get.snackbar('missing_fields'.tr, 'write_something'.tr);
      return;
    }

    setState(() => saving = true);
    final controller = Get.find<NoteController>();
    final note = widget.note;
    final ok = note == null
        ? await controller.createNote(title.text.trim(), content.text.trim())
        : await controller.updateNote(
            note,
            title.text.trim(),
            content.text.trim(),
          );
    if (!mounted) return;
    setState(() => saving = false);
    if (ok) Get.back();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.note != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? 'edit_note'.tr : 'add_note'.tr),
        actions: [
          IconButton(
            tooltip: 'save'.tr,
            onPressed: saving ? null : _saveNote,
            icon: saving
                ? SizedBox(
                    width: 22.r,
                    height: 22.r,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save_outlined),
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              CustomTextWidget(
                controller: title,
                hint: 'title_optional'.tr,
                isGradient: false,
                backgroundColor: Colors.white,
                textColor: AppConfig.textPrimary,
                borderColor: AppConfig.purple,
              ),
              SizedBox(height: 14.h),
              Expanded(
                child: CustomTextWidget(
                  controller: content,
                  hint: 'write_note'.tr,
                  maxLines: 100,
                  isGradient: false,
                  backgroundColor: Colors.white,
                  textColor: AppConfig.textPrimary,
                  borderColor: AppConfig.purple,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
