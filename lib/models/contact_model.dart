class ContactModel {
  int id;
  String name;
  String mobile;
  String email;
  String address;
  String company;
  String designation;
  String website;
  String image;
  bool favorite;

  ContactModel({
    this.id = 0,
    required this.name,
    required this.mobile,
    required this.email,
    required this.address,
    required this.company,
    required this.designation,
    required this.website,
    required this.image,
    this.favorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'email': email,
      'address': address,
      'company': company,
      'designation': designation,
      'website': website,
      'image': image,
      'favorite': favorite ? 1 : 0,
    };
  }

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(
      id: map['id'] ?? 0,
      name: map['name'] ?? '',
      mobile: map['mobile'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      company: map['company'] ?? '',
      designation: map['designation'] ?? '',
      website: map['website'] ?? '',
      image: map['image'] ?? '',
      favorite: map['favorite'] == 1,
    );
  }
}
