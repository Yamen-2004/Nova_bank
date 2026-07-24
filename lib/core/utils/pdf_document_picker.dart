import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

/// Picks a single PDF file via the device file picker, optionally
/// enforcing a maximum size. Shared by every "PDF only" upload flow
/// (Request Restructure's salary statement, Additional Information's
/// requested document) so the pick + size-check + feedback logic
/// isn't duplicated per feature.
abstract class PdfDocumentPicker {
  PdfDocumentPicker._();

  static Future<PlatformFile?> pick({int? maxBytes}) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf'],
    );
    if (result == null || result.files.isEmpty) return null;

    final file = result.files.single;
    if (maxBytes != null && file.size > maxBytes) {
      final maxMb = (maxBytes / (1024 * 1024)).round();
      Get.snackbar('File too large', 'File must be $maxMb MB or smaller.');
      return null;
    }
    return file;
  }
}
