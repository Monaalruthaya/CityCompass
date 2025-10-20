import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gp2_citycompass/helper/helper.dart';
import 'package:gp2_citycompass/model/image_location_model.dart';
import 'package:gp2_citycompass/screens/show_near_by_location_page.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ImageShowPage extends StatefulWidget {
  final XFile? image;

  const ImageShowPage({super.key, this.image});

  @override
  State<ImageShowPage> createState() => _ImageShowPageState();
}

class _ImageShowPageState extends State<ImageShowPage> {
  bool isFindLocation = false;
  ValueNotifier<bool> isLoading = ValueNotifier(false);
  int? selectedLocation;
  Map? data;

  String subTitle = '';
  ValueNotifier<List<LocationData>> dataList = ValueNotifier([]);

  PlaceModel? model;

  String errorMessage = '';

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        children: [
          Stack(
            children: [
              if (widget.image != null) ...[
                Image.file(
                  File(widget.image!.path),
                  fit: BoxFit.cover,
                  height: height / 1.5,
                  width: width,
                ),
              ],

              // Image.network(
              //   'https://upload.wikimedia.org/wikipedia/commons/5/56/Kedarnath_Temple_in_Rainy_season.jpg',
              //   fit: BoxFit.cover,
              //   height: height / 1.5,
              // ),

              Align(
                alignment: Alignment.topLeft,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    margin: const EdgeInsets.only(top: 40, left: 10),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.5,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                // height: isFindLocation ? height / 1.7 : height / 2.5,
                width: width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ValueListenableBuilder(
                      valueListenable: isLoading,
                      builder: (context, value, child) {
                        if (value) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (!isFindLocation) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const SizedBox(height: 20),
                                Text(
                                  'Ready to Explore?',
                                  style: textTheme.titleLarge,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  'AI will search for your location based on the selected image.',
                                  textAlign: TextAlign.center,
                                  style: textTheme.labelMedium,
                                ),
                                const SizedBox(height: 40),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.black,
                                          foregroundColor: Colors.white,
                                        ),
                                        onPressed: () async {
                                          isFindLocation = !isFindLocation;
                                          isLoading.value = true;
                                          File file = File(widget.image!.path);
                                          // dataList.value = await Helper.imageLocationFinder(file);
                                          try {
                                            var res = await Helper.askToGptForPlaceDetails(file);
                                            if (res is PlaceModel) {
                                              model = res;
                                              errorMessage = '';
                                            }
                                          } catch (e) {
                                            errorMessage =
                                                'We could not find the location of the image. Our AI is still learning.';
                                            debugPrint('$e');
                                          }
                                          setState(() {});
                                          isLoading.value = false;
                                          setState(() {});
                                        },
                                        label: const Text('About the place'),
                                        icon: const Icon(Icons.place),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xff003189),
                                          foregroundColor: Colors.white,
                                        ),
                                        onPressed: () async {
                                          isLoading.value = true;
                                          File file = File(widget.image!.path);
                                          // dataList.value = await Helper.imageLocationFinder(file);
                                          try {
                                            var res = await Helper.askToGptForSuggestNearbyPlaces(file);
                                            if (res is List<PlaceModel> && mounted) {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) {
                                                    return ShowNearByLocationPage(locationData: res);
                                                  },
                                                ),
                                              );
                                              // model = res.first;
                                              // errorMessage = '';
                                            }
                                          } catch (e) {
                                            errorMessage =
                                            'We could not find the location of the image. Our AI is still learning.';
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(errorMessage),
                                                duration: const Duration(seconds: 5),
                                              ),
                                            );
                                            print(e);
                                          }
                                          isLoading.value = false;
                                          setState(() {});
                                        },
                                        label: const Text('Suggest Nearby'),
                                        icon: const Icon(Icons.search),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        } else if (model != null) {
                          return Expanded(
                            child: SingleChildScrollView(
                              controller: scrollController,
                              padding: const EdgeInsets.only(left: 20,right: 20, bottom: 20,top:20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text('Here’s What We Found', style: textTheme.bodyMedium),
                                  const SizedBox(height: 30),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        model!.name ?? 'Unknown',
                                        style: textTheme.titleLarge,
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        model!.description ?? 'Unknown',
                                        style: textTheme.bodyLarge,
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        model!.address ?? 'Unknown',
                                        style: textTheme.bodySmall?.copyWith(color: Colors.grey),
                                      ),
                                      const SizedBox(height: 5),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        } else if (errorMessage.isNotEmpty) {
                          return Expanded(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 25),
                                    Text('No Data Found', style: textTheme.titleLarge),
                                    const SizedBox(height: 25),
                                    Text(
                                      errorMessage,
                                      style: textTheme.bodyLarge,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        } else {
                          return Expanded(
                            child: SingleChildScrollView(
                              controller: scrollController,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Select a location', style: textTheme.titleMedium),
                                  const SizedBox(height: 5),
                                  Text('Select the location where the image was taken.', style: textTheme.labelMedium),
                                  ValueListenableBuilder(
                                    valueListenable: dataList,
                                    builder: (context, value, child) {
                                      return ListView.builder(
                                        shrinkWrap: true,
                                        primary: false,
                                        // itemCount: 0,
                                        itemCount: value.length,
                                        padding: const EdgeInsets.only(bottom: 80, top: 20),
                                        itemBuilder: (context, index) {
                                          LocationData locationData = value[index];
                                          String city = locationData.address.city;
                                          String province = locationData.address.province;
                                          String country = locationData.address.country;
                                          List<double> gps = List.from(locationData.gps);
                                          double lat = 0;
                                          double long = 0;
                                          if (gps.isNotEmpty) {
                                            lat = gps[0];
                                            long = gps[1];
                                          }
                                          subTitle = '$lat, $long';

                                          String address = '$city, $province, $country';
                                          return Container(
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade200,
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            margin: const EdgeInsets.symmetric(vertical: 8),
                                            padding: const EdgeInsets.only(right: 12, top: 12, bottom: 12),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: RadioListTile(
                                                    value: selectedLocation,
                                                    contentPadding: EdgeInsets.zero,
                                                    groupValue: index,
                                                    activeColor: const Color(0xff003189),
                                                    onChanged: (value) {
                                                      selectedLocation = index;
                                                      setState(() {});
                                                    },
                                                    title: Text(
                                                      address,
                                                      style: textTheme.labelLarge,
                                                    ),
                                                    subtitle: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        const SizedBox(height: 5),
                                                        Text(
                                                          subTitle,
                                                          style: textTheme.labelMedium?.copyWith(color: Colors.grey),
                                                        ),
                                                        const SizedBox(height: 5),
                                                        InkWell(
                                                          onTap: () {
                                                            openGoogleMap(latitude: lat, longitude: long);
                                                          },
                                                          child: Row(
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
                                                    ),
                                                  ),
                                                ),
                                                TextButton(
                                                  onPressed: () async {},
                                                  child: const Text('Show Details'),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: Visibility(
        visible: isLoading.value == false,
        child: Container(
          height: kToolbarHeight,
          color: Colors.white,
          padding: const EdgeInsets.all(10),
          child: TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Change Image'),
          ),
        ),
      ),
    );
  }

  Future<void> imageLocationFinder() async {
    const url = "https://picarta.ai/classify";
    const apiToken = "3DCJH8V6M10GNQ0H5ELR";
    const headers = {"Content-Type": "application/json"};

    // XFile convert to base64
    final bytes = await File(widget.image!.path).readAsBytes();
    final base64Image = base64Encode(bytes);
    print('base64Image ===> $base64Image');
    //
    const centerLatitude = 25.1972359;
    const centerLongitude = 55.2740897;
    const radius = null;
    const topK = 10;
    //
    var payload = {
      "TOKEN": apiToken,
      "IMAGE": base64Image,
      "TOP_K": topK,
      "Center_LATITUDE": centerLatitude,
      "Center_LONGITUDE": centerLongitude,
      "RADIUS": radius,
    };

    Uri uri = Uri.parse(url);

    var response = await http.post(uri, headers: headers, body: jsonEncode(payload));

    if (response.statusCode == 200) {
      Map map = jsonDecode(response.body);
      Map<String, dynamic> dataMap = map['topk_predictions_dict'];
      print('dataMap ==> $dataMap');
      List<LocationData> locationData = [];
      dataMap.forEach((key, value) {
        print('key ==> $key');
        print('value ==> $value');
        locationData.add(LocationData.fromMap(value));
      });
      dataList.value = locationData;
      print('data ==> $data');
      print('response.body ++>> ${response.body}');
    }
  }

  Future<void> openGoogleMap({required num latitude, required num longitude}) async {
    try {
      final googleUrl = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
      await launchUrlString(googleUrl);
    } catch (e) {
      print(e);
    }
  }

// Future getAddressFromLatLng(double latitude, double longitude) async {
//   try {
//     List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
//
//     if (placemarks.isNotEmpty) {
//       Placemark place = placemarks[0];
//       String address = '${place.street}, ${place.locality}, ${place.postalCode}, ${place.country}';
//       print('getAddressFromLatLng: $address');
//       subTitle = address;
//       setState(() {});
//     }
//   } catch (e) {
//     print(e);
//     return '';
//   }
//   return '';
// }
}
