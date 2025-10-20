class LocationData {
  Address address;
  double confidence;
  List<double> gps;

  LocationData({required this.address, required this.confidence, required this.gps});

  LocationData.empty()
      : address = Address.empty(),
        confidence = 0,
        gps = [];

  LocationData.fromMap(Map<String, dynamic> map)
      : address = Address.fromMap(map['address']),
        confidence = map['confidence'],
        gps = map['gps'].cast<double>();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address'] = address.toJson();
    data['confidence'] = confidence;
    data['gps'] = gps;
    return data;
  }
}

class Address {
  String city;
  String country;
  String province;

  Address({required this.city, required this.country, required this.province});

  Address.empty()
      : city = '',
        country = '',
        province = '';

  Address.fromMap(Map<String, dynamic> map)
      : city = map['city'],
        country = map['country'],
        province = map['province'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['city'] = city;
    data['country'] = country;
    data['province'] = province;
    return data;
  }
}

class PlaceModel {
  String? name;
  String? address;
  String? description;
  List<String>? images;
  num? latitude;
  num? longitude;

  PlaceModel({this.name,this.address, this.description, this.images, this.latitude, this.longitude});
}
