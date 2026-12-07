import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../config/app_config.dart';
import '../controllers/note_controller.dart';
import '../routes/app_routes.dart';
import '../widgets/app_navigation.dart';
import '../widgets/app_navigation_drawer.dart';
import '../widgets/note_card.dart';
import '../widgets/note_search_bar.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Get.find<NoteController>().loadNotes();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notes = Get.find<NoteController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Lekho Note',
          style: TextStyle(fontSize: 21.sp, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 8.h),
            Obx(
              () => NoteSearchBar(
                controller: searchController,
                hasQuery: notes.search.value.isNotEmpty,
                onChanged: (value) => notes.search.value = value,
                onClear: () {
                  searchController.clear();
                  notes.search.value = '';
                },
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: Obx(() {
                if (notes.isLoading.value && notes.notes.isEmpty) {
                  return Center(child: CircularProgressIndicator());
                }
                final filtered = notes.filteredNotes;
                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.note_add_outlined,
                          size: 70.r,
                          color: AppConfig.purpleLight,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          notes.search.value.isEmpty
                              ? 'no_notes'.tr
                              : 'no_search_results'.tr,
                        ),
                      ],
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: notes.loadNotes,
                  child: ListView.separated(
                    physics: AlwaysScrollableScrollPhysics(),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => SizedBox(height: 10.h),
                    itemBuilder: (_, index) {
                      final note = filtered[index];
                      return NoteCard(
                        note: note,
                        onTap: () =>
                            Get.toNamed(AppRoutes.noteEditor, arguments: note),
                        onTrash: () => notes.moveToTrash(note),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(AppRoutes.noteEditor),
        backgroundColor: AppConfig.purple,
        foregroundColor: Colors.white,
        icon: Icon(Icons.add),
        label: Text('add_note'.tr),
      ),
      drawer: AppNavigationDrawer(),
      bottomNavigationBar: AppBottomNavigationBar(),
    );
  }
}
