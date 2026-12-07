import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/note_controller.dart';
import '../widgets/app_navigation.dart';
import '../widgets/app_navigation_drawer.dart';

class TrashView extends StatelessWidget {
  const TrashView({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = Get.find<NoteController>();
    return Scaffold(
      appBar: AppBar(title: Text('trash'.tr)),
      drawer: const AppNavigationDrawer(),
      bottomNavigationBar: const AppBottomNavigationBar(),
      body: Obx(() {
        if (notes.trash.isEmpty) {
          return Center(child: Text('empty_trash'.tr));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: notes.trash.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (_, index) {
            final note = notes.trash[index];
            return Card(
              child: ListTile(
                title: Text(note.title.isEmpty ? 'untitled'.tr : note.title),
                subtitle: Text(
                  note.content,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'restore') notes.restore(note);
                    if (value == 'delete') {
                      Get.defaultDialog(
                        title: 'delete_permanently'.tr,
                        middleText: 'delete_confirmation'.tr,
                        textConfirm: 'delete'.tr,
                        textCancel: 'cancel'.tr,
                        confirmTextColor: Colors.white,
                        onConfirm: () {
                          notes.permanentlyDelete(note);
                          Get.back();
                        },
                      );
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(value: 'restore', child: Text('restore'.tr)),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text('delete_permanently'.tr),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
