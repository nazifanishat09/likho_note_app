import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../core/services/api_service.dart';
import '../core/services/secure_storage_service.dart';
import '../models/note_model.dart';
import '../routes/app_routes.dart';

class NoteController extends GetxController {
  final notes = <NoteModel>[].obs;
  final trash = <NoteModel>[].obs;
  final isLoading = false.obs;
  final search = ''.obs;

  List<NoteModel> get filteredNotes {
    final query = search.value.trim().toLowerCase();
    if (query.isEmpty) return notes;
    return notes
        .where(
          (note) =>
              note.title.toLowerCase().contains(query) ||
              note.content.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    _loadTrash();
  }

  Future<void> loadNotes() async {
    if (!await _ensureAuthToken()) return;
    isLoading.value = true;
    try {
      final response = await ApiService.instance.get('/api/notes');
      final list = _extractList(response.data);
      notes.assignAll(list);
    } on DioException catch (error) {
      await _handleRequestError(error, 'Could not load notes');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> createNote(String title, String content) async {
    if (!await _ensureAuthToken()) return false;
    try {
      final requestData = <String, dynamic>{'content': content};
      if (title.trim().isNotEmpty) requestData['title'] = title.trim();
      final response = await ApiService.instance.post(
        '/api/notes',
        data: requestData,
      );
      final data = _extractNote(response.data);
      if (data != null) {
        notes.insert(0, data);
      } else {
        await loadNotes();
      }
      return true;
    } on DioException catch (error) {
      await _handleRequestError(error, 'Could not add note');
      return false;
    }
  }

  Future<bool> updateNote(NoteModel note, String title, String content) async {
    if (note.id.isEmpty) return false;
    if (!await _ensureAuthToken()) return false;
    try {
      final response = await ApiService.instance.put(
        '/api/notes/${note.id}',
        data: {'title': title, 'content': content},
      );
      final updated =
          _extractNote(response.data) ??
          note.copyWith(
            title: title,
            content: content,
            updatedAt: DateTime.now(),
          );
      final index = notes.indexWhere((item) => item.id == note.id);
      if (index >= 0) notes[index] = updated;
      return true;
    } on DioException catch (error) {
      await _handleRequestError(error, 'Could not update note');
      return false;
    }
  }

  Future<bool> _ensureAuthToken() async {
    final token = await SecureStorageService.instance.read('auth_token');
    if (token != null && token.trim().isNotEmpty) return true;
    Get.offAllNamed(AppRoutes.login);
    Get.snackbar('login_required'.tr, 'login_to_manage_notes'.tr);
    return false;
  }

  Future<void> _handleRequestError(DioException error, String action) async {
    if (error.response?.statusCode == 401) {
      await SecureStorageService.instance.delete('auth_token');
      await SecureStorageService.instance.delete('user_email');
      Get.offAllNamed(AppRoutes.login);
      Get.snackbar('session_expired'.tr, 'login_to_manage_notes'.tr);
      return;
    }
    Get.snackbar(action, _errorMessage(error));
  }

  Future<void> moveToTrash(NoteModel note) async {
    notes.removeWhere((item) => item.id == note.id);
    trash.insert(0, note);
    await _saveTrash();
  }

  Future<bool> permanentlyDelete(NoteModel note) async {
    try {
      await ApiService.instance.delete('/api/notes/${note.id}');
      trash.removeWhere((item) => item.id == note.id);
      await _saveTrash();
      return true;
    } on DioException catch (error) {
      trash.removeWhere((item) => item.id == note.id);
      await _saveTrash();
      Get.snackbar('Removed locally', _errorMessage(error));
      return true;
    }
  }

  Future<void> restore(NoteModel note) async {
    trash.removeWhere((item) => item.id == note.id);
    await createNote(note.title, note.content);
    await _saveTrash();
  }

  Future<void> _loadTrash() async {
    final raw = await SecureStorageService.instance.read('trash_notes');
    if (raw == null) return;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      trash.assignAll(
        list.map(
          (item) => NoteModel.fromJson(Map<String, dynamic>.from(item as Map)),
        ),
      );
    } catch (_) {
      trash.clear();
    }
  }

  Future<void> _saveTrash() async {
    await SecureStorageService.instance.write(
      'trash_notes',
      jsonEncode(trash.map((note) => note.toJson()).toList()),
    );
  }

  List<NoteModel> _extractList(dynamic data) {
    dynamic list = data;
    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      list = map['notes'] ?? map['data'] ?? map['results'];
    }
    if (list is Map) {
      final map = Map<String, dynamic>.from(list);
      list = map['notes'] ?? map['data'];
    }
    if (list is! List) return <NoteModel>[];
    return list
        .whereType<Map>()
        .map((item) => NoteModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  NoteModel? _extractNote(dynamic data) {
    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      final payload = map['note'] ?? map['data'];
      if (payload is Map) {
        return NoteModel.fromJson(Map<String, dynamic>.from(payload));
      }
      if (map.containsKey('_id') || map.containsKey('id')) {
        return NoteModel.fromJson(map);
      }
    }
    return null;
  }

  String _errorMessage(DioException error) {
    final data = error.response?.data;
    if (data is Map) {
      return (data['message'] ?? data['error'] ?? 'Something went wrong')
          .toString();
    }
    return error.message ?? 'Unable to connect to the server';
  }
}
