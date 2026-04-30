class ResGetState {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser; // null
  final bool isFree;
  final bool accountExist;
  final String message;
  final List<StateModel> data;
  final dynamic errors;

  ResGetState({
    required this.isSuccess,
    this.newtoken,
    required this.emailVerified,
    required this.paymentPaid,
    this.accessUser,
    required this.isFree,
    required this.accountExist,
    required this.message,
    required this.data,
    this.errors,
  });

  factory ResGetState.fromJson(Map<String, dynamic> json) {
    return ResGetState(
      isSuccess: json['isSuccess'],
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'],
      paymentPaid: json['paymentPaid'],
      accessUser: json['accessUser'],
      isFree: json['isFree'],
      accountExist: json['accountExist'],
      message: json['message'],
      data: (json['data'] as List)
          .map((e) => StateModel.fromJson(e))
          .toList(),
      errors: json['errors'],
    );
  }
}
class StateModel {
  final int idState;
  final String idCountry; // dari API dikirim sebagai String
  final String stateName;
  final String? createdAt;
  final String? updatedAt;

  StateModel({
    required this.idState,
    required this.idCountry,
    required this.stateName,
    this.createdAt,
    this.updatedAt,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      idState: json['id_state'],
      idCountry: json['id_country'],
      stateName: json['state_name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
