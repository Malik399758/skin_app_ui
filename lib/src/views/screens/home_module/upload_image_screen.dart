import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skin_app_ui/src/components/app_images/app_images.dart';
import 'package:skin_app_ui/src/components/custom_widget/blue_button.dart';
import 'package:skin_app_ui/src/components/custom_widget/reuse_text.dart';

class UploadImageScreen extends StatefulWidget {
  const UploadImageScreen({super.key});

  @override
  State<UploadImageScreen> createState() => _UploadImageScreenState();
}

class _UploadImageScreenState extends State<UploadImageScreen> {
  File? selectedImage;
  final ImagePicker _picker = ImagePicker();

  /// Pick image from gallery
  Future<void> pickFromGallery() async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  /// Capture image from camera
  Future<void> pickFromCamera() async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const Spacer(),

              ReuseText(
                text: 'You can capture or upload photo from the gallery.',
                color: Colors.grey,
               // textAlign: TextAlign.center,
              ),

              const Spacer(flex: 2),

              /// Image preview
              Expanded(
                flex: 5,
                child: selectedImage == null
                    ? Image.asset(
                  AppImages.firstImg,
                  fit: BoxFit.contain,
                )
                    : Image.file(
                  selectedImage!,
                  fit: BoxFit.contain,
                ),
              ),

              const Spacer(flex: 2),

              BlueButton(
                txt: 'Upload from gallery',
                onTap: pickFromGallery,
              ),

              const SizedBox(height: 20),

              BlueButton(
                txt: 'Capture',
                onTap: pickFromCamera,
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
