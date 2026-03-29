class RegisterRequestModel {
  const RegisterRequestModel({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.dateOfBirth,
    required this.gender,
  });

  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;
  final String dateOfBirth;
  final String gender;

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'email': email,
      'phone_number': phoneNumber,
      'password': password,
      'date_of_birth': dateOfBirth,
      'gender': gender,
    };
  }
}
