// "address": {
// "street": "Kulas Light",
// "suite": "Apt. 556",
// "city": "Gwenborough",
// "zipcode": "92998-3874",
// "geo": {
// "lat": "-37.3159",
// "lng": "81.1496"
// }
// },

class AddressModel {
  final String street;
  final String suite;
  final String city;
  final String zipcode;

  const AddressModel({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      street: json['street'] as String,
      suite: json['suite'] as String,
      city: json['city'] as String,
      zipcode: json['zipcode'] as String,
    );
  }


  Map<String, dynamic> toJson() {
    return{
      "street": street,
      "suite": suite,
      "city": city,
      "zipcode": zipcode,
    };
  }
}
