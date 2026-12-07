import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../config/app_config.dart';
import '../controllers/note_controller.dart';
import '../routes/app_routes.dart';
import '../widgets/app_navigation.dart';
import '../widgets/note_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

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
            TextField(
              controller: searchController,
              onChanged: (value) =>
                  Get.find<NoteController>().search.value = value,
              decoration: InputDecoration(
                hintText: 'search_notes'.tr,
                prefixIcon: const Icon(Icons.search, color: AppConfig.purple),
                suffixIcon: Obx(
                  () => notes.search.value.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: AppConfig.purple,
                          ),
                          onPressed: () {
                            searchController.clear();
                            notes.search.value = '';
                          },
                        ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: const BorderSide(
                    color: AppConfig.purple,
                    width: 1.4,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: const BorderSide(
                    color: AppConfig.purpleDark,
                    width: 2,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: Obx(() {
                if (notes.isLoading.value && notes.notes.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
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
                final columns = MediaQuery.sizeOf(context).width > 600 ? 3 : 2;
                return RefreshIndicator(
                  onRefresh: notes.loadNotes,
                  child: GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 10.w,
                      mainAxisSpacing: 10.h,
                      mainAxisExtent: 160.h,
                    ),
                    itemCount: filtered.length,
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
        icon: const Icon(Icons.add),
        label: Text('add_note'.tr),
      ),
      drawer: const AppNavigationDrawer(),
      bottomNavigationBar: const AppBottomNavigationBar(),
    );
  }
}
