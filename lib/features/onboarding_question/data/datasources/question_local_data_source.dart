import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import '../../../../core/error/exceptions.dart';

abstract class QuestionLocalDataSource {
  Future<String> saveAudioFile(String filePath);
  Future<String> saveVideoFile(String filePath);
  Future<void> deleteAudioFile(String filePath);
  Future<void> deleteVideoFile(String filePath);
}

class QuestionLocalDataSourceImpl implements QuestionLocalDataSource {
  @override
  Future<String> saveAudioFile(String filePath) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = path.basename(filePath);
      final destinationPath = path.join(directory.path, 'audio', fileName);
      
      final destinationDir = Directory(path.dirname(destinationPath));
      if (!await destinationDir.exists()) {
        await destinationDir.create(recursive: true);
      }

      final sourceFile = File(filePath);
      final destinationFile = await sourceFile.copy(destinationPath);
      
      return destinationFile.path;
    } catch (e) {
      throw CacheException('Failed to save audio file: $e');
    }
  }

  @override
  Future<String> saveVideoFile(String filePath) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = path.basename(filePath);
      final destinationPath = path.join(directory.path, 'video', fileName);
      
      final destinationDir = Directory(path.dirname(destinationPath));
      if (!await destinationDir.exists()) {
        await destinationDir.create(recursive: true);
      }

      final sourceFile = File(filePath);
      final destinationFile = await sourceFile.copy(destinationPath);
      
      return destinationFile.path;
    } catch (e) {
      throw CacheException('Failed to save video file: $e');
    }
  }

  @override
  Future<void> deleteAudioFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      throw CacheException('Failed to delete audio file: $e');
    }
  }

  @override
  Future<void> deleteVideoFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      throw CacheException('Failed to delete video file: $e');
    }
  }
}

