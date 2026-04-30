import 'dart:convert';
import 'dart:io';
import 'package:rikod_dev/core/utilis/loading_page.dart';
import 'package:rikod_dev/data/model/auth/res_bumi_putra.dart';
import 'package:rikod_dev/data/provider/provider_renewal.dart';
import 'package:rikod_dev/data/provider/provider_rikod.dart';
import 'package:rikod_dev/presentation/pages/Auth/VerifikasEmail/verifikasi_email.dart';
import 'package:rikod_dev/presentation/pages/Home/costum_button_nav.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/exceptions/either.dart';
import '../../core/exceptions/failure.dart';
import '../../core/exceptions/safe_api_call.dart';
import '../../core/utilis/nav_utils.dart';
import '../../core/utilis/notification_utils.dart';
import '../../core/utilis/prefs.dart';
import '../../presentation/pages/Auth/Register/pilih_pakej.dart';
import '../../presentation/pages/Auth/ResetPassword/hasil_semakan.dart';
import '../../presentation/pages/Auth/ResetPassword/not_founc.dart';
import '../../presentation/pages/Auth/ResetPassword/pop_up_new_email.dart';
import '../../presentation/pages/Auth/ResetPassword/pop_up_succes.dart';
import '../../presentation/pages/Auth/ResetPassword/send_email.dart';
import '../../presentation/pages/Auth/VerifikasEmail/verfy_email.dart';
import '../../presentation/pages/Auth/welcome_page.dart';
import '../../presentation/pages/Settings/EditProfile/edit_dashboard.dart';
import '../data_source/data_global.dart';
import '../data_source/shared_pref.dart';
import 'package:rikod_dev/data/model/auth/res_signup_google.dart';
import '../model/auth/res_login.dart';
import '../model/Auth/res_register.dart';
import '../model/Base_Response.dart';
import '../model/auth/req_register.dart';
import '../model/auth/res_bpt.dart';
import '../model/auth/res_business.dart';
import '../model/auth/res_bussinesactivity.dart';
import '../model/auth/res_check_email.dart';
import '../model/auth/res_city.dart';
import '../model/auth/res_dun.dart';
import '../model/auth/res_gender.dart';
import '../model/auth/res_get_education.dart';
import '../model/auth/res_get_kadusahawan.dart';
import '../model/auth/res_get_study.dart';
import '../model/auth/res_nation.dart';
import '../model/auth/res_parlement.dart';
import '../model/auth/res_post_new_email.dart';
import '../model/auth/res_profile.dart';
import '../model/auth/res_religion.dart';
import '../model/auth/res_reset_email.dart';
import '../model/auth/res_reset_ic.dart';
import '../model/auth/res_send_otp.dart';
import '../model/auth/res_send_verify.dart';
import '../model/auth/res_state.dart';
import '../model/auth/res_status.dart';
import '../model/auth/res_sub_activity.dart';
import '../model/auth/res_tamu.dart';
import '../model/auth/res_term.dart';
import '../model/auth/res_verifyemail.dart';
import '../repositories/repository_auth.dart';

class ProviderAuth extends ChangeNotifier {
  final RepoAuth repo = RepoAuth();
  final PrefsUtils prefs = PrefsUtils();


  //==loading
  bool isLoadingLogin = false;
  bool isLoadingLogout = false;
  bool isLoadingRegister = false;
  bool isLoadingCheck = false;
  bool isLoadingGender = false;
  bool isLoadingNation = false;
  bool isLoadingReligion = false;
  bool isLoadingBusiness = false;
  bool isLoadingBusinessActivity = false;
  bool isLoadingState = false;
  bool isLoadingCity = false;
  bool isLoadingParliament = false;
  bool isLoadingDun = false;
  bool isLoadingSendEmail = false;
  bool isLoadingCekVerify = false;


  //==res
  ResLogin? loginResponse;
  ResRegister? registerResponse;
  BaseResponse? baseResponse;
  RegisterRequest registerData = RegisterRequest();
  ResGetGender? genderResponse;
  ResGetNation? nationResponse;
  ResGetReligion? religionResponse;
  ResGetBusinessType? businessResponse;
  ResGetBusinessAcivity? businessActivityResponse;
  ResGetState? stateResponse;
  ResGetCity? cityResponse;
  List<ResGetParliament> parliamentResponse = [];
  List<ResGetDun> dunResponse = [];
  BaseResponse? sendEmailResponse;
  ResVerifyAccount? verifyEmailResponse;


  Future<void> Login(BuildContext context, String phone,
      String password, String status) async {
    isLoadingLogin = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

    Either<Failure, ResLogin> response = await safeApiCall(
        call: () => repo.Login(phone, password), context: context);
    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () {
            Nav.back();
          },
          widget: Text(
            'Sila semak semula nombor telefon dan kata laluan anda.',
            textAlign: TextAlign.center,
          ),
        );
      },
      success: (res) async {
        if (res.data != null) {
          loginResponse = res;
          dataGlobal.setUser(loginResponse!.data!.user!);
          dataGlobal.setLoginData(loginResponse!);
          // User disimpan sebagai JSON string
          String userJson = jsonEncode(loginResponse!.data!.user);
          String loginJson = jsonEncode(loginResponse);
          await prefs.save('user', userJson);
          await prefs.save('login', loginJson);
          // navigate ke home
          if (status == 'register') {
            clearRegisterData();
            Nav.toAll(LoadingPage());// atau langsung ke login page
          } else{
            Nav.toAll(RekodDashboard());
          }

        } else if (res.isSuccess == false){
          NotificationUtils.showDialogError(
            context,
                () {
              Nav.back();
            },
            widget: Text(
              'Sila semak semula nombor telefon dan kata laluan anda.',
              textAlign: TextAlign.center,
            ),
          );
        }
      },
    );
    isLoadingLogin = false;
    notifyListeners();
  }

  Future<void> Loginemail(BuildContext context,
      String email,String userName, String status) async {
    isLoadingLogin = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

    Either<Failure, ResLogin> response = await safeApiCall(
        call: () => repo.Loginemailonly(email), context: context);
    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () {
            Nav.back();
          },
          widget: Text(
          'Log masuk gagal. Sila cuba sebentar lagi.',
            textAlign: TextAlign.center,
          ),
        );
      },
      success: (res) async {
        if (res.data != null) {
          loginResponse = res;
          dataGlobal.setUser(loginResponse!.data!.user!);
          dataGlobal.setLoginData(loginResponse!);
          // User disimpan sebagai JSON string
          String userJson = jsonEncode(loginResponse!.data!.user);
          String loginJson = jsonEncode(loginResponse);
          await prefs.save('user', userJson);
          await prefs.save('login', loginJson);

          // navigate ke home
          if (status == 'register') {
            clearRegisterData();
            Nav.toAll(PilihanPakejPage(type: 'register',));// atau langsung ke login page
          } else{
            Nav.toAll(RekodDashboard());
          }

        } else {
          NotificationUtils.showDialogError(
            context,
                () {
                  signUpWithGoogle(context, userName: userName, userEmail: email);
            },
            widget: Text(
              res.message,
              textAlign: TextAlign.center,
            ),
          );
        }
      },
    );
    isLoadingLogin = false;
    notifyListeners();
  }

  Future<void> logOut(BuildContext context) async {
    isLoadingLogout = true;
    notifyListeners();

    Either<Failure, BaseResponse> response = await safeApiCall(
      call: () => repo.logOut(),
      context: context,
    );

    response.when(
      error: (e) {
        debugPrint('Gagal ambil data profil user: ${e.message}');
      },
      success: (res) async {
        await prefs.clear('token');
        await prefs.clear('user');
        dataGlobal.setToken('');
        baseResponse = res;
        Nav.toAll(WelcomePage());
        await Prefs().clearSession();
      },
    );

    isLoadingLogout = false;
    notifyListeners();
  }


  void setField(String key, dynamic value) {
    switch (key) {
      case "userName":
        registerData.userName = value;
        break;

      case "userBirthdate":
        registerData.userBirthdate = value;
        break;

      case "userGender":
        registerData.userGender = value;
        break;

      case "userEmail":
        registerData.userEmail = value;
        break;

      case "userPassword":
        registerData.userPassword = value;
        break;

      case "confirmPassword":
        registerData.confirmPassword = value;
        break;

      case "userTelp":
        registerData.userTelp = value;
        break;

      case "userAddress":
        registerData.userAddress = value;
        break;

      default:
        throw Exception("Field $key tidak dikenal");
    }

    notifyListeners();
  }



  Future<void> register(BuildContext context) async {
    isLoadingRegister = true;
    notifyListeners();

    final response = await safeApiCall(
      call: () => repo.register(registerData.toJson()),
      context: context,
    );

    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(
            e.message,
            textAlign: TextAlign.center,
          ),
        );
      },
      success: (res) async {
        if (res.isSuccess) {
          registerResponse = res;

          await Login(
            context,
            registerData.userEmail!,
            registerData.userPassword!,
            'login',
          );
        } else {
          NotificationUtils.showDialogError(
            context,
                () => Nav.back(),
            widget: Text(
              res.message,
              textAlign: TextAlign.center,
            ),
          );
        }
      },
    );

    isLoadingRegister = false;
    notifyListeners();
  }







  void clearRegisterData() {
    registerData = RegisterRequest(); // reset semua field ke default
    notifyListeners(); // beri tahu UI untuk update jika perlu
  }

  Future<void> CheckEmail(BuildContext context, String phone,
      String email) async {
    isLoadingCheck = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

    Either<Failure, BaseResponse> response = await safeApiCall(
        call: () => repo.CheckEmail(phone, email), context: context);
    response.when(
      error: (e) {
        print('provider check email');
        NotificationUtils.showDialogError(
          context,
              () {
            Nav.back();
          },
          widget: Text(
            'Nombor telefon atau emel anda telah digunakan',
            textAlign: TextAlign.center,
          ),
        );
      },
      success: (res) async {
        if (res.success == true) {
          // navigate ke home
          setField("email", email ?? "");
          setField("phone", '60${phone}' ?? "");
          // Nav.to(const LokasiPribadi());
        }else{
          NotificationUtils.showDialogError(
            context,
                () {
              Nav.back();
            },
            widget: Text(
              'Nombor telefon atau emel anda telah digunakan',
              textAlign: TextAlign.center,
            ),
          );
        }
      },
    );
    isLoadingCheck = false;
    notifyListeners();
  }

  bool isLoadingProfile = false;
  ResGetProfile? profileResponse;
  ProfileData? profile;


  Future<void> getProfile(BuildContext context) async {
    isLoadingProfile = true;
    notifyListeners();

    Either<Failure, ResGetProfile> response = await repo.profile();

    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(
            e.message,
            textAlign: TextAlign.center,
          ),
        );
      },
      success: (res) {
        profileResponse = res;
        profile = res.data;               // ⬅️ STATE PROVIDER
        dataGlobal.setProfileData(profile); // opsional (cache)
        dataGlobal.setProfileData(profileResponse?.data);
        Provider.of<ProviderRenewal>(context, listen: false).checkRenewal(context);
        Provider.of<ProviderRikod>(context, listen: false).getCompanyDetail(context);


      },
    );

    isLoadingProfile = false;
    notifyListeners();
  }

  Future<void> getGender(BuildContext context) async {
    isLoadingGender = true;
    notifyListeners();

    Either<Failure, ResGetGender> response = await repo.GetGender();

    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(e.message, textAlign: TextAlign.center),
        );
      },
      success: (res) {
        genderResponse = res;
      },
    );

    isLoadingGender = false;
    notifyListeners();
  }

  Future<void> getNation(BuildContext context) async {
    isLoadingNation = true;
    notifyListeners();

    Either<Failure, ResGetNation> response = await repo.GetNation();

    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(e.message, textAlign: TextAlign.center),
        );
      },
      success: (res) {
        nationResponse = res;
      },
    );

    isLoadingNation = false;
    notifyListeners();
  }

  Future<void> getReligion(BuildContext context) async {
    isLoadingReligion = true;
    notifyListeners();

    Either<Failure, ResGetReligion> response = await repo.GetReligion();

    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(e.message, textAlign: TextAlign.center),
        );
      },
      success: (res) {
        religionResponse = res;
      },
    );

    isLoadingReligion = false;
    notifyListeners();
  }

  Future<void> getBusinessType(BuildContext context) async {
    isLoadingBusiness = true;
    notifyListeners();

    Either<Failure, ResGetBusinessType> response = await repo.GetBusinessType();

    response.when(
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(e.message, textAlign: TextAlign.center),
        );
      },
      success: (res) {
        businessResponse = res;
      },
    );

    isLoadingBusiness = false;
    notifyListeners();
  }

  /// GET Business Activity
  Future<void> getBusinessActivity(BuildContext context) async {
    isLoadingBusinessActivity = true;
    notifyListeners();

    final response = await repo.getBusinessActivity();

    response.when(
      success: (res) => businessActivityResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingBusinessActivity = false;
    notifyListeners();
  }

  /// GET State
  Future<void> getState(BuildContext context) async {
    isLoadingState = true;
    notifyListeners();

    final response = await repo.getState();

    response.when(
      success: (res) => stateResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingState = false;
    notifyListeners();
  }

  /// GET City by State
  Future<void> getCity(BuildContext context, String idState) async {
    isLoadingCity = true;
    notifyListeners();

    final response = await repo.getCity(idState);

    response.when(
      success: (res) => cityResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingCity = false;
    notifyListeners();
  }

  /// GET Parliament by State
  Future<void> getParliament(BuildContext context, String idState) async {
    isLoadingParliament = true;
    notifyListeners();

    final response = await repo.getParliament(idState);

    response.when(
      success: (res) => parliamentResponse = res, // pastikan res adalah List<ResGetParliament>
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingParliament = false;
    notifyListeners();
  }

  /// GET Dun by Parliament
  Future<void> getDun(BuildContext context, String idParliament) async {
    isLoadingDun = true;
    notifyListeners();

    final response = await repo.getDun(idParliament);

    response.when(
      success: (res) => dunResponse = res, // pastikan res adalah List<ResGetDun>
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingDun = false;
    notifyListeners();
  }


  bool isLoadingBpt = false;
  ResGetBpt? bptResponse;

  Future<void> getBpt(BuildContext context) async {
    isLoadingBpt = true;
    notifyListeners();

    final response = await repo.getBpt();

    response.when(
      success: (res) => bptResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingBpt = false;
    notifyListeners();
  }

  bool isLoadingStatus = false;
  ResGetStatus? statusResponse;

  Future<void> getMaritalStatus(BuildContext context) async {
    isLoadingStatus = true;
    notifyListeners();

    final response = await repo.getMaritalStatus();

    response.when(
      success: (res) => statusResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingStatus = false;
    notifyListeners();
  }

  bool isLoadingBumiPutra = false;
  ResGetBumiPutra? bumiPutraResponse;

  Future<void> getBumiPutra(BuildContext context) async {
    isLoadingBumiPutra = true;
    notifyListeners();

    final response = await repo.getBumiPutra();

    response.when(
      success: (res) => bumiPutraResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(
          e.message,
          textAlign: TextAlign.center,
        ),
      ),
    );

    isLoadingBumiPutra = false;
    notifyListeners();
  }


  bool isLoadingTamu = false;
  ResGetTamuDesa? tamuResponse;

  Future<void> getTamuDesa(BuildContext context) async {
    isLoadingTamu = true;
    notifyListeners();

    final response = await repo.getTamuDesa();

    response.when(
      success: (res) => tamuResponse = res,
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Nav.back(),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingTamu = false;
    notifyListeners();
  }



// ---------- SEND EMAIL ----------
  Future<void> sendEmail(BuildContext context) async {
    isLoadingSendEmail = true;
    notifyListeners();

    final response = await repo.sendemail();

    response.when(
      success: (res) {
        sendEmailResponse = res;
        Nav.toAll(VerifyEmail());
        },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingSendEmail = false;
    notifyListeners();
  }

  //---------subactivity--------------------------//
  bool isLoading = false;
  ResGetSubActivity? subActivityResponse;

  Future<void> fetchSubActivity() async {
    isLoading = true;
    notifyListeners();

    try {
      final Either<Failure, ResGetSubActivity> response = await repo.getSubActivity();

      response.when(
        success: (res) => subActivityResponse = res,
        error: (e) {
          // Bisa diganti sesuai kebutuhan misal snack bar atau dialog
          if (kDebugMode) print('Error: ${e.message}');
        },
      );
    } catch (e, stackTrace) {
      if (kDebugMode) print(stackTrace);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ---------- Education ----------
  bool isLoadingEducation = false;
  ResGetTarafPendidikan? educationResponse;

  Future<void> fetchEducation() async {
    isLoadingEducation = true;
    notifyListeners();

    try {
      final Either<Failure, ResGetTarafPendidikan> response = await repo.getEducation();

      response.when(
        success: (res) => educationResponse = res,
        error: (e) {
          if (kDebugMode) print('Error Education: ${e.message}');
        },
      );
    } catch (e, stackTrace) {
      if (kDebugMode) print(stackTrace);
    } finally {
      isLoadingEducation = false;
      notifyListeners();
    }
  }

  // ---------- Study ----------
  bool isLoadingStudy = false;
  ResGetStudy? studyResponse;

  Future<void> fetchStudy() async {
    isLoadingStudy = true;
    notifyListeners();

    try {
      final Either<Failure, ResGetStudy> response = await repo.getStudy();

      response.when(
        success: (res) => studyResponse = res,
        error: (e) {
          if (kDebugMode) print('Error Study: ${e.message}');
        },
      );
    } catch (e, stackTrace) {
      if (kDebugMode) print(stackTrace);
    } finally {
      isLoadingStudy = false;
      notifyListeners();
    }
  }

  // ---------- CEK VERIFY EMAIL ----------
  Future<void> cekVerifyEmail(BuildContext context, String stype) async {
    isLoadingCekVerify = true;
    notifyListeners();

    final response = await repo.cekverifyemail();

    response.when(
      success: (res) {
        verifyEmailResponse = res;
      },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(e.message, textAlign: TextAlign.center),
      ),
    );

    isLoadingCekVerify = false;
    notifyListeners();
  }


  bool istermLoading = false;
  TermConditionResponse? termConditionResponse;

  // ---------- GET TERM & CONDITIONS ----------
  Future<void> getTermCondition(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    final response = await repo.termcondition();

    response.when(
      success: (res) {
        termConditionResponse = res;
      },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(
          e.message,
          textAlign: TextAlign.center,
        ),
      ),
    );

    isLoading = false;
    notifyListeners();
  }


  // ---------- Loading States ----------
  bool isLoadingResetEmail = false;
  bool isLoadingResetIC = false;

  // ---------- Data ----------
  ResGetResetPasswordEmail? resetEmailResponse;
  ResGetResetPasswordIC? resetICResponse;

  // ---------- RESET PASSWORD EMAIL ----------
  Future<void> resetPasswordEmail(BuildContext context, String email) async {
    isLoadingResetEmail = true;
    notifyListeners();

    final response = await repo.ResetPasswordEmail(email);

    response.when(
      success: (res) async {

        resetEmailResponse = res;
        if (res.data.resetLink != null && res.data.resetLink.isNotEmpty) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => ResetSuccessPopup(email: email),
          );
          //   final uri = Uri.parse(res.data.resetLink);
        //   if (await canLaunchUrl(uri)) {
        // await launchUrl(uri, mode: LaunchMode.externalApplication);
        // Navigator.pop(context);
        // }
      }
        // NotificationUtils.showDialogSuccess(
        //   context,
        //       () => Navigator.pop(context),
        //   widget: Text(res.message, textAlign: TextAlign.center),
        // );
      },
      error: (e) => Nav.toAll(NotFoundReset())
    );

    isLoadingResetEmail = false;
    notifyListeners();
  }

  // ---------- RESET PASSWORD IC ----------
  Future<void> resetPasswordIC(BuildContext context, String ic) async {
    isLoadingResetIC = true;
    notifyListeners();

    final response = await repo.ResetPasswordIc(ic);

    response.when(
      success: (res) {
        resetICResponse = res;
        final email = res.data?.email;
        if (email != null) {
          Nav.to(
            HasilSemakan(
              oldemail: email,
              oldic: ic,
            ),
          );
        } else(
        NotificationUtils.showDialogError(context, Nav.back,widget: Text('Sila cuba lagi dalam beberapa saat.'))
        );
        // NotificationUtils.showDialogSuccess(
        //   context,
        //       () => Navigator.pop(context),
        //   widget: Text(res.message, textAlign: TextAlign.center),
        // );
      },
        error: (e) => Nav.toAll(NotFoundReset())
    );

    isLoadingResetIC = false;
    notifyListeners();
  }

  bool isLoadingCheckEmail = false;

  ResCheckEmail? checkEmailResponse;
  ResPostSendNewEmail? sendNewEmailResponse;
  String? oldEmail;
  String? newEmail;

  // Simpan data email
  void saveEmailData({String? oldEmail, String? newEmail}) {
    this.oldEmail = oldEmail;
    this.newEmail = newEmail;
    notifyListeners();
  }

  // Clear data email
  void clearEmailData() {
    oldEmail = null;
    newEmail = null;
    notifyListeners();
  }

  // Getter optional
  String? get getOldEmail => oldEmail;
  String? get getNewEmail => newEmail;
  // ----------------------------------------------------
  // 🔵 1. Check Email Availability
  // ----------------------------------------------------
  Future<void> checkAvailableEmail(
      BuildContext context, String oldEmail, String newEmail,String ic) async {
    isLoadingCheckEmail = true;
    notifyListeners();

    final response = await repo.CheckAviliabelEmail(ic, newEmail);

    response.when(
      success: (res) {


        if(res.success == true) {
          print(res.success);
          print('iko');

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => ResetSuccessNewPopup(status: "succes"),
          );
          clearEmailData();
        }else (

            showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => ResetSuccessNewPopup(status: "failed"),
        )
        // checkEmailResponse = res;
        // if(checkEmailResponse!.success == true){
        //   sendNewEmail(context, oldEmail, newEmail ,ic);
        // }else{
        //   showDialog(
        //     context: context,
        //     barrierDismissible: false,
        //     builder: (context) => ResetSuccessNewPopup(status: "error"),
         );
        // }
      },
      error: (e) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => ResetSuccessNewPopup(status: "error"),
        );
      },
    );

    isLoadingCheckEmail = false;
    notifyListeners();
  }

  // ----------------------------------------------------
  // 🔵 2. Send New Email (PostNewEmail)
  // ----------------------------------------------------
  Future<void> sendNewEmail(
      BuildContext context, String oldEmail, String newEmail, String ic) async {
    isLoadingSendEmail = true;
    notifyListeners();

    final response = await repo.PostNewEmail(oldEmail, newEmail, ic);

    response.when(
      success: (res) {
        sendNewEmailResponse = res;
        clearEmailData();

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => ResetSuccessNewPopup(status: "succes"),
        );
      },
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Navigator.pop(context),
          widget: Text(e.message, textAlign: TextAlign.center),
        );
      },
    );

    isLoadingSendEmail = false;
    notifyListeners();
  }


  ResGetKadUsahawan? kadUsahawanResponse;

  Future<void> getKadUsahawan(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    final response = await repo.GetKadUsahawan();

    response.when(
      success: (res) {
        kadUsahawanResponse = res;
      },
      error: (e) => NotificationUtils.showDialogError(
        context,
            () => Navigator.pop(context),
        widget: Text(
          e.message,
          textAlign: TextAlign.center,
        ),
      ),
    );

    isLoading = false;
    notifyListeners();
  }


  bool isLoadingSendOtp = false;
  ResSendOtp? sendOtpResponse;

  Future<void> sendOtp(BuildContext context) async {
    isLoadingSendOtp = true;
    notifyListeners();

    final response = await repo.sendotp();

    response.when(
      success: (res) {
        sendOtpResponse = res;
        Nav.toAll(EmailVerificationPage());
      },
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(
            e.message,
            textAlign: TextAlign.center,
          ),
        );
      },
    );

    isLoadingSendOtp = false;
    notifyListeners();
  }

  // ================= VERIFY OTP =================
  bool isLoadingVerifyOtp = false;
  ResSendVerify? verifyOtpResponse;

  Future<void> verifyOtp(
      BuildContext context,
      String code,
      ) async {
    isLoadingVerifyOtp = true;
    notifyListeners();

    final response = await repo.verifyotp(code);

    response.when(
      success: (res) {
        verifyOtpResponse = res;
        Nav.toAll(RekodDashboard());
      },
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Nav.back(),
          widget: Text(
            e.message,
            textAlign: TextAlign.center,
          ),
        );
      },
    );

    isLoadingVerifyOtp = false;
    notifyListeners();
  }

  // ================= RESET =================
  void reset() {
    sendOtpResponse = null;
    verifyOtpResponse = null;
    notifyListeners();
  }

  bool isLoadingGoogle = false;
  ResSignUpGoogle? googleResponse;

  GoogleUser? get user => googleResponse?.data.user;
  String? get token => googleResponse?.data.accessToken;

  Future<void> signUpWithGoogle(
      BuildContext context, {
        required String userName,
        required String userEmail,
      }) async {

      isLoadingGoogle = true;
      notifyListeners();

      final response = await repo.SignUpGoogle(userName, userEmail);

      response.when(
        success: (res) async {
          googleResponse = res;
          // ✅ SIMPAN FLAG REGISTER BARU
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('is_new_google_register', true);
         Loginemail(context, userEmail, userName,'register');
        },
        error: (e) {
          NotificationUtils.showDialogError(
            context,
                () => Nav.back(),
            widget: Text(
              'Log masuk gagal. Sila cuba sebentar lagi.',
              textAlign: TextAlign.center,
            ),
          );
        },
      );
      isLoadingGoogle = false;
      notifyListeners();
  }

  void clear() {
    googleResponse = null;
    notifyListeners();
  }

}