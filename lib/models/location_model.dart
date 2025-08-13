/// Created By: Amjad Jamali Created on 13-Aug-2025
class LocationModel {
   double latitude=0;
   double longitude=0;
   double radius=0; //this is radius in meters

   LocationModel.empty();

  LocationModel(this.latitude, this.longitude, {this.radius=100});
  LocationModel.fromCoordinates(String coordinates, {this.radius=100}){
    List<String> latLang = coordinates.split(',');
    if(latLang.length==2){
      latitude = double.tryParse(latLang.first.trim()) ?? 0.0;
      longitude = double.tryParse(latLang.last.trim()) ?? 0.0;
    }
  }

  bool get isNotEmpty{
    return longitude!=0.0 && latitude!=0.0;
  }

  @override
  String toString() => '$longitude,$latitude';

}
