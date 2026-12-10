import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraScreen {

  static Future<String?> openCamera() async {
    PermissionStatus status = await Permission.camera.request();

    if (status.isGranted) {
      final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.camera,
      );

      return image?.path;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }

    return null;
  }
}