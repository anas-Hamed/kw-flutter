// ignore_for_file: must_be_immutable

import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/Helpers/size_config.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:url_launcher/url_launcher.dart';
class LocationShow extends StatefulWidget {
  final Company company;
  Function? onFailCallback;
  static late CameraPosition _cameraPosition;

  LocationShow({Key? key, required this.company,this.onFailCallback}) : super(key: key) {
    if (company.location != null) {
      _cameraPosition = CameraPosition(
          target: LatLng(company.location!.lat, company.location!.lng),
          zoom: 10);
    }
  }

  @override
  _LocationShowState createState() => _LocationShowState();
}

class _LocationShowState extends State<LocationShow> {
  bool locationLoading = false;
  @override
  Widget build(BuildContext context) {
    return (widget.company.location != null)
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 8,
              ),
              Text(
                "location".tr(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: SizeConfig.width,
                  height: SizeConfig.width * 9 / 16,
                  child: Stack(
                    children: [
                      GoogleMap(
                        initialCameraPosition: LocationShow._cameraPosition,
                        zoomControlsEnabled: false,
                        mapToolbarEnabled: false,
                        mapType: MapType.normal,
                        markers: {
                          Marker(
                              markerId: MarkerId('1'),
                              position: LocationShow._cameraPosition.target,
                              infoWindow:
                                  InfoWindow(title: "${widget.company.arName}"))
                        },
                      ),
                      Positioned(
                        left: 15,
                          bottom: 15,
                          child: FloatingActionButton(
                            mini: true,
                        child: locationLoading? CircularProgressIndicator() : Icon(Icons.map,color: Colors.white,),
                            onPressed: ()async {
                              setState(() {
                                locationLoading = true;
                              });

                              Utils.determinePosition().then((value)async {
                                String googleUrl = 'http://maps.google.com/maps?daddr=${LocationShow._cameraPosition.target.latitude},${ LocationShow._cameraPosition.target.longitude}&saddr=${value.latitude},${value.longitude}';
                                if (await canLaunch(googleUrl)) {
                                  await launch(googleUrl);
                                  setState(() {
                                    locationLoading = false;
                                  });
                                } else {
                                  if(widget.onFailCallback != null){
                                    widget.onFailCallback!();
                                  }
                                }
                              });

                            },
                      ))
                    ],
                  ),
                ),
              )
            ],
          )
        : Center();
  }


}
