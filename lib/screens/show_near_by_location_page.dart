import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:gp2_citycompass/helper/helper.dart';
import 'package:gp2_citycompass/helper/keep_alive_page.dart';
import 'package:gp2_citycompass/model/image_location_model.dart';
import 'package:gp2_citycompass/screens/show_location_details_page.dart';

class ShowNearByLocationPage extends StatefulWidget {
  final List<PlaceModel> locationData;

  const ShowNearByLocationPage({super.key, required this.locationData});

  @override
  State<ShowNearByLocationPage> createState() => _ShowNearByLocationPageState();
}

class _ShowNearByLocationPageState extends State<ShowNearByLocationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Near By Location'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 10, right: 10, top: 20, bottom: 80),
        child: StaggeredGrid.count(
          crossAxisCount: 4,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: List.generate(
            widget.locationData.length,
            (index) {
              PlaceModel model = widget.locationData[index];
              return KeepAlivePage(
                child: FutureBuilder(
                  future: Helper.askToGptForGetImages(model.name ?? ''),
                  builder: (context, snapshot) {
                    if (snapshot.data != null && snapshot.data!.isNotEmpty) {
                      String photo = snapshot.data!['photoUrl'];
                      return StaggeredGridTile.count(
                        crossAxisCellCount: index.isEven ? 2 : 2,
                        mainAxisCellCount: index.isEven ? 4 : 3,
                        child: InkWell(
                          onTap: () {
                            PlaceModel model = widget.locationData[index];
                            model.images = [photo];

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return ShowLocationDetailsPage(
                                    model: model,
                                  );
                                },
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Stack(
                              children: [
                                if (photo.isNotEmpty) ...[
                                  Image.network(
                                    photo,
                                    fit: BoxFit.cover,
                                    height: double.infinity,
                                    width: double.infinity,
                                  ),
                                  Container(
                                    height: double.infinity,
                                    width: double.infinity,
                                    color: Colors.black.withOpacity(0.3),
                                  )
                                ] else ...[
                                  Container(
                                    height: double.infinity,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.indigo.withOpacity(0.2),
                                          Colors.indigoAccent.withOpacity(0.5),
                                          Colors.indigo.withOpacity(0.5),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${model.name}',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black,
                                              blurRadius: 10,
                                              offset: Offset(2, 2),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        '${model.address}',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black,
                                              blurRadius: 10,
                                              offset: Offset(2, 2),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                    return StaggeredGridTile.count(
                      crossAxisCellCount: index.isEven ? 2 : 2,
                      mainAxisCellCount: index.isEven ? 4 : 3,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return ShowLocationDetailsPage(model: model);
                            },
                          ),
                        );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            children: [
                              Container(
                                height: double.infinity,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.indigo.withOpacity(0.2),
                                      Colors.indigoAccent.withOpacity(0.5),
                                      Colors.indigo.withOpacity(0.5),
                                    ],
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${model.name}',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 10,
                                            offset: Offset(2, 2),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      '${model.address}',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 10,
                                            offset: Offset(2, 2),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
