// --- MAP PAGE ---
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';

class PickMapPage extends StatefulWidget {
  const PickMapPage({super.key});

  @override
  State<PickMapPage> createState() => _PickMapPageState();
}

class _PickMapPageState extends State<PickMapPage> {
  LatLng? pickedLatLng;
  GoogleMapController? mapController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Lokasi"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () async {
              if (pickedLatLng != null) {
                final placemarks = await placemarkFromCoordinates(
                  pickedLatLng!.latitude,
                  pickedLatLng!.longitude,
                );

                final place = placemarks.first;

                Navigator.pop(context, {
                  "provinsi": place.administrativeArea ?? "",
                  "kota": place.locality ?? place.subAdministrativeArea ?? "",
                  "kecamatan": place.subLocality ?? "",
                  "lat": pickedLatLng!.latitude,
                  "lng": pickedLatLng!.longitude,
                });
              }
            },
          )
        ],
      ),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(5.987966267540532, 116.09759084739204), // Jakarta default
          zoom: 12,
        ),
        onMapCreated: (controller) => mapController = controller,
        onTap: (pos) {
          setState(() => pickedLatLng = pos);
        },
        markers: pickedLatLng != null
            ? {
          Marker(
            markerId: const MarkerId("picked"),
            position: pickedLatLng!,
          )
        }
            : {},
      ),
    );
  }
}
