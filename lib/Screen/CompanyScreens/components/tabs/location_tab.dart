import 'dart:async';
import 'package:explorer_app/Helpers/my_colors.dart';
import 'package:explorer_app/Helpers/utils.dart';
import 'package:explorer_app/Models/CompanyRequest.dart';
import 'package:explorer_app/Screen/AboutAppScreens/terms.dart';
import 'package:explorer_app/Screen/CompanyScreens/components/tabs/Bloc/location_tab_bloc.dart';
import 'package:flutter/material.dart';
import 'package:bloc_stuff/GlobalComponents/bloc_widget.dart';
import 'package:easy_localization/easy_localization.dart' as L;
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationTab extends StatefulWidget {
  final Function(int) onNext;
  final Map validation;

  final CompanyRequest companyRequest;

  const LocationTab(
      {Key? key,
      required this.onNext,
      required this.validation,
      required this.companyRequest})
      : super(key: key);

  @override
  _LocationTabState createState() => _LocationTabState();
}

class _LocationTabState extends BlocWidget<LocationTab, LocationTabBloc> {
  bool isApprove = false;
  bool locationLoading = false;
  Set<Marker> markers = {};

  get okToSubmit => widget.companyRequest.id != null || isApprove;

  Completer<GoogleMapController> mapController = Completer();
  CameraPosition _cameraPosition = CameraPosition(
      target: LatLng(29.30194430423775, 47.98109773301786), zoom: 10);

  @override
  void initState() {
    bloc = LocationTabBloc();
    if (widget.companyRequest.location.isNotEmpty) {
      addPosition(widget.companyRequest.location['lat'], widget.companyRequest.location['lng']);
    }
    super.initState();
  }

  @override
  Widget? loadingWidget() => null;

  @override
  Widget parentWidget({child}) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: ElevatedButton(
          style: ButtonStyle(
              padding: MaterialStateProperty.all(EdgeInsets.all(12)),
              backgroundColor: MaterialStateProperty.all(
                  okToSubmit ? MyColors.primaryColor : Colors.grey),
              elevation: MaterialStateProperty.all(0),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(borderRadius: BorderRadius.zero))),
          onPressed: !okToSubmit
              ? null
              : () {
                  widget.onNext(3);
                },
          child: Text('save'.tr()),
        ),
        body: child);
  }

  @override
  Widget builderWidget(BuildContext context, state) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: Stack(
                children: [
                  GoogleMap(
                    zoomControlsEnabled: false,
                    mapToolbarEnabled: false,
                    mapType: MapType.normal,
                    initialCameraPosition: _cameraPosition,
                    onMapCreated: (GoogleMapController controller) {
                      mapController.complete(controller);
                    },
                    markers: markers,
                  ),
                  Positioned(
                      bottom: 8,
                      left: 8,
                      child: FloatingActionButton(
                        mini: true,
                        child: floatActionIcon(),
                        onPressed: addOrClearPosition,
                      ))
                ],
              ),
            ),
          ),
        ),
        if (widget.companyRequest.id == null)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Checkbox(
                    value: isApprove,
                    onChanged: (v) {
                      setState(() {
                        isApprove = (v == true);
                      });
                    }),
                Text('accept_conditions'.tr()),
                TextButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => Terms(),
                      ));
                    },
                    child: Text('terms'.tr())),
              ],
            ),
          )
      ],
    );
  }

  Widget floatActionIcon() {
    if (locationLoading) {
      return CircularProgressIndicator();
    } else if (markers.isEmpty) {
      return Icon(Icons.add);
    }
    return Icon(Icons.remove);
  }

  addOrClearPosition() {
    if (markers.isEmpty) {
      addPositionFromCurrent();
    } else {
      clearPosition();
    }
  }

  clearPosition() {
    setState(() {
      markers.clear();
      widget.companyRequest.location = {};
    });
  }

  addPositionFromCurrent() {
    setState(() {
      locationLoading = true;
    });
    Utils.determinePosition().then((value) async {
      addPosition(value.latitude, value.longitude);
      setState(() {
        locationLoading = false;
      });
    });
  }

  addPosition(lat, lng) async {
    markers.add(Marker(
        markerId: MarkerId('1'),
        draggable: true,
        onDrag: (value) {
          widget.companyRequest.location = {
            'lat': value.latitude,
            'lng': value.longitude
          };
        },
        position: LatLng(lat, lng),
        infoWindow: InfoWindow(title: widget.companyRequest.arName)));

    final GoogleMapController controller = await mapController.future;

    controller.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(target: LatLng(lat, lng), zoom: 17)));
    widget.companyRequest.location = {'lat': lat, 'lng': lng};
  }
}
