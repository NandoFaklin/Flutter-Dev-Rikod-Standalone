import 'dart:convert';
import 'dart:io';

import 'package:rikod_dev/core/network/base_url.dart';
import 'package:rikod_dev/data/model/auth/res_login.dart';
import 'package:rikod_dev/data/model/auth/res_business.dart';
import 'package:rikod_dev/data/model/auth/res_city.dart';
import 'package:rikod_dev/data/model/auth/res_gender.dart';
import 'package:rikod_dev/data/model/auth/res_get_kadusahawan.dart';
import 'package:rikod_dev/data/model/auth/res_get_study.dart';
import 'package:rikod_dev/data/model/auth/res_nation.dart';
import 'package:rikod_dev/data/model/auth/res_religion.dart';
import 'package:rikod_dev/data/model/auth/res_reset_email.dart';
import 'package:rikod_dev/data/model/auth/res_reset_ic.dart';
import 'package:rikod_dev/data/model/auth/res_signup_google.dart';
import 'package:rikod_dev/data/model/auth/res_verifyemail.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../core/exceptions/dio_handler.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/error_handler.dart';
import '../../core/exceptions/failure.dart';
import '../data_source/data_global.dart';
import '../model/Base_Response.dart';
import '../model/Auth/res_register.dart';
import '../model/auth/res_bpt.dart';
import '../model/auth/res_bumi_putra.dart';
import '../model/auth/res_bussinesactivity.dart';
import '../model/auth/res_check_email.dart';
import '../model/auth/res_dun.dart';
import '../model/auth/res_get_education.dart';
import '../model/auth/res_parlement.dart';
import '../model/auth/res_post_new_email.dart';
import '../model/auth/res_profile.dart';
import '../model/auth/res_send_otp.dart';
import '../model/auth/res_send_verify.dart';
import '../model/auth/res_state.dart';
import '../model/auth/res_status.dart';
import '../model/auth/res_sub_activity.dart';
import '../model/auth/res_tamu.dart';
import '../model/auth/res_term.dart';


class RepoAuth {
  Future<Either<Failure, ResLogin>> Login(
      String phone,
      String password,
      ) async {
    try {
      Response res = await dio.post(
        Api.login,
        data: jsonEncode({
          "email": phone,
          "password": password,
        }),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResLogin.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResSignUpGoogle>> SignUpGoogle(
      String username,
      String email,
      ) async {
    try {
      Response res = await dio.post(
        Api.signUpGoogle,
        data: jsonEncode({
          "user_name": username,
          "user_email": email,
        }),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResSignUpGoogle.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  Future<Either<Failure, ResLogin>> Loginemailonly(
      String email,
      ) async {
    try {
      Response res = await dio.post(
        Api.loginemail(email),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResLogin.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }
  Future<Either<Failure, BaseResponse>> logOut() async {
    try {
      Response res = await dio.get(
        Api.logout,
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(BaseResponse.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetProfile>> profile() async {
    try {
      Response res = await dio.get(
        Api.profile,
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetProfile.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResRegister>> register(Map<String, dynamic> data) async {
    try {
      Response res = await dio.post(
        Api.register,
        data: data,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      return Either.success(ResRegister.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResRegister>> updateProfile(FormData formData) async {
    try {
      final res = await dio.post(
        Api.updateprofile(dataGlobal.profileData?.id ?? ""),
        data: formData,
        options: Options(
          headers: {
            'Authorization': dataGlobal.token,
            // ⛔ JANGAN set content-type manual
          },
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      return Either.success(ResRegister.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  Future<Either<Failure, BaseResponse>> CheckEmail(
      String phone,
      String email,
      ) async {
    try {
      Response res = await dio.get(
        Api.checkemail,
        data: {"phone": phone, "email": email},
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(BaseResponse.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
        print('repo check email');
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }



  Future<Either<Failure, ResGetGender>> GetGender() async {
    try {
      Response res = await dio.get(
        Api.gender,
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetGender.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }
  Future<Either<Failure, ResGetNation>> GetNation() async {
    try {
      Response res = await dio.get(
        Api.nation,
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetNation.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }
  Future<Either<Failure, ResGetReligion>> GetReligion() async {
    try {
      Response res = await dio.get(
        Api.religion,
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetReligion.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetBusinessType>> GetBusinessType() async {
    try {
      Response res = await dio.get(
        Api.businesstype,
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetBusinessType.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetBusinessType>> getBusinessType() async {
    try {
      Response res = await dio.get(
        Api.businesstype,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetBusinessType.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  /// GET Business Activity
  Future<Either<Failure, ResGetBusinessAcivity>> getBusinessActivity() async {
    try {
      Response res = await dio.get(
        Api.businessactivity,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetBusinessAcivity.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  /// GET State
  Future<Either<Failure, ResGetState>> getState() async {
    try {
      Response res = await dio.get(
        Api.state,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetState.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetCity>> getCity(String idState) async {
    try {
      Response res = await dio.get(
          "${Api.city}?id_state=$idState",
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetCity.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, List<ResGetParliament>>> getParliament(String idState) async {
    try {
      Response res = await dio.get(
        "${Api.parliament}?id_state=$idState",
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      // res.data adalah List dari API
      List<ResGetParliament> list = (res.data as List)
          .map((e) => ResGetParliament.fromJson(e))
          .toList();

      return Either.success(list);
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, List<ResGetDun>>> getDun(String idParliament) async {
    try {
      Response res = await dio.get(
        "${Api.dun}?id_parliament=$idParliament",
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );

      List<ResGetDun> list = (res.data as List)
          .map((e) => ResGetDun.fromJson(e))
          .toList();

      return Either.success(list);
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetBpt>> getBpt() async {
    try {
      Response res = await dio.get(
        Api.bpt,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetBpt.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetStatus>> getMaritalStatus() async {
    try {
      Response res = await dio.get(
        Api.status,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetStatus.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetTamuDesa>> getTamuDesa() async {
    try {
      Response res = await dio.get(
        Api.tamu,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetTamuDesa.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetSubActivity>> getSubActivity() async {
    try {
      Response res = await dio.get(
        Api.subaktivity,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetSubActivity.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, BaseResponse>> sendemail() async {
    try {
      Response res = await dio.post(
        Api.sendemail,
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(BaseResponse.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResVerifyAccount>> cekverifyemail() async {
    try {
      Response res = await dio.get(
        Api.cekverify,
        data: {
          "email" : dataGlobal.loginData?.data?.user?.userEmail ?? "",
        },
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResVerifyAccount.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, TermConditionResponse>> termcondition() async {
    try {
      Response res = await dio.get(
        Api.Term,
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(TermConditionResponse.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetTarafPendidikan>> getEducation() async {
    try {
      Response res = await dio.get(
        Api.education,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetTarafPendidikan.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }
  Future<Either<Failure, ResGetStudy>> getStudy() async {
    try {
      Response res = await dio.get(
        Api.study,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetStudy.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetResetPasswordEmail>> ResetPasswordEmail(String email) async {
    try {
      Response res = await dio.post(
        Api.ResetEmail(email),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetResetPasswordEmail.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetResetPasswordIC>> ResetPasswordIc(String Ic) async {
    try {
      Response res = await dio.get(
        Api.ResetIc(Ic),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetResetPasswordIC.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }


  Future<Either<Failure, ResCheckEmail>> CheckAviliabelEmail(String ic , String newEmail) async {
    try {
      Response res = await dio.post(
        Api.CheckEmail(newEmail,ic),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResCheckEmail.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResPostSendNewEmail>> PostNewEmail(String oldEmail , String newEmail, String ic) async {
    try {
      Response res = await dio.post(
        Api.SendNewEmail(newEmail,oldEmail,ic),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResPostSendNewEmail.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetKadUsahawan>> GetKadUsahawan() async {
    try {
      Response res = await dio.get(
        Api.getrKadUsahawan(dataGlobal.user?.idUser ?? ""),
        options: Options(
          headers: {'Authorization': dataGlobal.token},
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResGetKadUsahawan.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResGetBumiPutra>> getBumiPutra() async {
    try {
      Response res = await dio.get(
        Api.bumiputra,
        options: Options(
          validateStatus: (status) => status == 200 || status == 400,
        ),
      );
      return Either.success(ResGetBumiPutra.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) print(st);
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResSendOtp>> sendotp() async {
    try {
      Response res = await dio.post(
        Api.sendOtp(dataGlobal.loginData?.data?.user?.idUser ?? 0),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResSendOtp.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, ResSendVerify>> verifyotp(String code) async {
    try {
      Response res = await dio.post(
        Api.verifyOtp(dataGlobal.loginData?.data?.user?.idUser ?? 0,code),
        options: Options(
          validateStatus: (status) {
            return status == 200 || status == 400;
          },
        ),
      );

      return Either.success(ResSendVerify.fromJson(res.data));
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      return Either.error(ErrorHandler.handle(e).failure);
    }
  }

}


