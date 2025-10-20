import 'package:flutter/material.dart';
import 'package:gp2_citycompass/model/image_location_model.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ShowLocationDetailsPage extends StatefulWidget {
  final PlaceModel model;

  const ShowLocationDetailsPage({super.key, required this.model});

  @override
  State<ShowLocationDetailsPage> createState() => _ShowLocationDetailsPageState();
}

class _ShowLocationDetailsPageState extends State<ShowLocationDetailsPage> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        children: [
          /// Image
          Align(
            alignment: Alignment.topCenter,
            child: Stack(
              children: [
                if (widget.model.images?.isNotEmpty ?? false) ...[
                  Image.network(
                    widget.model.images![0],
                    fit: BoxFit.cover,
                    height: height / 2,
                    width: double.infinity,
                  ),
                ],
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(top: 40, left: 10),
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            blurRadius: 2,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// Details
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * .4,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Location Insights',
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Details may not always be perfect—our AI is constantly learning!',
                      style: textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    Text(
                      widget.model.name ?? '',
                      style: textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.model.description ?? '',
                      style: textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.model.address ?? '',
                      style: textTheme.bodyMedium?.copyWith(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    if(widget.model.latitude != null && widget.model.longitude != null) ...[
                      const SizedBox(height: 10),
                      InkWell(
                        onTap: () {
                          openGoogleMap(latitude: widget.model.latitude!, longitude: widget.model.longitude!);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Show on map',
                              style: textTheme.labelLarge
                                  ?.copyWith(color: const Color(0xff003189)),
                            ),
                            const Icon(
                              Icons.location_on,
                              size: 15,
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ),
                    ],


                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 30),
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff003189),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text('Close'),
        ),
      ),
    );
  }

  Future<void> openGoogleMap({required num latitude, required num longitude}) async {
    try {
      final googleUrl = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
      await launchUrlString(googleUrl);
    } catch (e) {
      print(e);
    }
  }
}
