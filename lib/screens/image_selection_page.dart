import 'package:flutter/material.dart';
import 'package:gp2_citycompass/helper/auth_helper.dart';
import 'package:gp2_citycompass/screens/image_show_page.dart';
import 'package:gp2_citycompass/screens/welcome_screen.dart';
import 'package:image_picker/image_picker.dart';

class ImageSelectionPage extends StatefulWidget {
  const ImageSelectionPage({super.key});

  @override
  State<ImageSelectionPage> createState() => _ImageSelectionPageState();
}

class _ImageSelectionPageState extends State<ImageSelectionPage> {
  XFile? image;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Stack(
            children: [
              Container(
                width: width,
                color: Colors.indigo.shade400,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    Align(
                      alignment: Alignment.topRight,
                      child: TextButton.icon(
                        style: IconButton.styleFrom(foregroundColor: Colors.white70),
                        onPressed: () async {
                          showAdaptiveDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog.adaptive(
                                content: const Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Text('Sign Out', textAlign: TextAlign.center),
                                    SizedBox(height: 10),
                                    Text('Are you sure you want to sign out?'),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                                    onPressed: () async {
                                      await AuthHelper.signOut();
                                      if (context.mounted) {
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) {
                                              return const WelcomeScreen();
                                            },
                                          ),
                                          (route) {
                                            return false;
                                          },
                                        );
                                      }
                                    },
                                    child: const Text('Sign Out'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        icon: const Icon(Icons.logout_outlined),
                        label: const Text('Sign Out'),
                      ),
                    ),
                    const SizedBox(height: 70),
                    Image.asset(
                      'assets/images/show_map.png',
                      height: 150,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Discover Riyadh',
                      style: textTheme.titleLarge?.copyWith(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Capture a location or upload a photo, and let our AI guide you through the city',
                      style: textTheme.labelMedium?.copyWith(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: height / 2.5,
                  width: width,
                  color: Colors.white,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 50),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Expanded(child: Divider()),
                            const SizedBox(width: 10),
                            Text('OR', style: textTheme.labelMedium),
                            const SizedBox(width: 10),
                            const Expanded(child: Divider()),
                          ],
                        ),
                      ),
                      const SizedBox(height: 50),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.indigo),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: ListTile(
                          leading: const Icon(Icons.image_outlined),
                          title: Text(
                            'Select the Image from Gallery',
                            style: textTheme.labelLarge,
                          ),
                          subtitle: Text('PNG, JPG, JPEG', style: textTheme.labelMedium?.copyWith(color: Colors.grey)),
                          onTap: () async {
                            var selectedImage = await ImagePicker().pickImage(
                              source: ImageSource.gallery,
                              imageQuality: 30,
                            );
                            if (selectedImage != null) {
                              image = selectedImage;
                              if (context.mounted) {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return ImageShowPage(image: selectedImage);
                                    },
                                  ),
                                );
                              }
                              setState(() {});
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: height / 1.75,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                var selectedImage = await ImagePicker().pickImage(
                  source: ImageSource.camera,
                  imageQuality: 30,
                );
                if (selectedImage != null) {
                  image = selectedImage;
                  if (context.mounted) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return ImageShowPage(image: selectedImage);
                        },
                      ),
                    );
                  }
                  setState(() {});
                }
              },
              icon: const Icon(Icons.camera_alt_outlined),
              label: const Text('Use Camera'),
            ),
          ),
        ],
      ),
    );
  }
}
