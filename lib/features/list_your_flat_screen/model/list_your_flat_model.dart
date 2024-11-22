class ListYourFlatModel {
  String selectedFlatType;
  String flatDescription;
  String rentPerPerson;
  List<String> selectedAmenities;
  List<String> personalImages;
  String personalVideo;

  ListYourFlatModel({
    required this.selectedFlatType,
    required this.flatDescription,
    required this.rentPerPerson,
    required this.selectedAmenities,
    required this.personalImages,
    required this.personalVideo,
  });

  factory ListYourFlatModel.fromJson(Map<String, dynamic> json) {
    return ListYourFlatModel(
      selectedFlatType: json['selectedFlatType'] ?? '',
      flatDescription: json['flatDescription'] ?? '',
      rentPerPerson: json['rentPerPerson'] ?? '',
      selectedAmenities: List<String>.from(json['selectedAmenities'] ?? []),
      personalImages: List<String>.from(json['personalImages'] ?? []),
      personalVideo: json['personalVideo'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selectedFlatType': selectedFlatType,
      'flatDescription': flatDescription,
      'rentPerPerson': rentPerPerson,
      'selectedAmenities': selectedAmenities,
      'personalImages': personalImages,
      'personalVideo': personalVideo,
    };
  }
}
