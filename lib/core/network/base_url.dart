class Api{
  // static const String  baseUrl =           "https://staging.datappk.com/";
  // static const String  baseUrl2 =           "https://staging-biz.datappk.com/";
  static const String  baseUrl3 =           "https://dev-mybzar.datappk.com/";
  static const String  baseUrl =           "https://login.datappk.com/";
  static const String  baseUrl2 =           "https://biz.datappk.com/";
  static const String  baseUrlapilv2 =     "${baseUrl}api/v2/";
  static const String  baseUrlapiv3 =      "${baseUrl2}api/v3/";
  static const String  baseUrlapiv4 =      "${baseUrl3}api/v4/";
  static const String  baseUrlapidatappk =      "${baseUrl2}api/";

  //================================ auth============================//
  static const String  login =              "${baseUrlapidatappk}login";
  static const String  signUpGoogle =        "${baseUrlapidatappk}signupWithGoogle";
  static  String  loginemail(email) =>       "${baseUrlapidatappk}login?email=${email}&is_google=true";
  static const String  logout =             "${baseUrlapidatappk}logout";
  static const String  register =           "${baseUrlapidatappk}signup";
  static String  updateprofile(id) =>       "${baseUrlapilv2}updateProfile/${id}";
  static const String  checkemail =         "${baseUrlapilv2}cekAccount";
  static const String  profile =            "${baseUrlapilv2}me";
  static const String  sendemail =          "${baseUrlapilv2}send/verify";
  static const String  cekverify =          "${baseUrlapiv3}cek/verify";
  static  String  sendOtp(id) =>          "${baseUrlapidatappk}emailVerificationCode?id_user=${id}";
  static  String  verifyOtp(id,code) =>          "${baseUrlapidatappk}verifyCode?id_user=${id}&verification_code=${code}";
  static String  getrKadUsahawan(id) =>     "${baseUrlapilv2}companyCard?id_user=${id}";
  static String  getrKadUsahawan2(id) =>     "${baseUrlapilv2}companyCard/pdf?id_user=${id}";
  static String  downloadKadUsahawan2(id) =>     "${baseUrlapilv2}companyCard/download?id_user=${id}";
  static const String  Term =               "${baseUrlapilv2}getTermsAndCondtion";
  static  String  ResetEmail(email) =>      "${baseUrlapilv2}forgot/password?email=${email}&is_forgot_email=1&is_submit=1";
  static  String  ResetIc(ic) =>            "${baseUrlapilv2}checkEmail?no_ic=${ic}";
  static  String  CheckEmail(newemail , ic) =>    "${baseUrlapilv2}forgot/email?new_email=${newemail}&ic_number=${ic}";
  static  String  SendNewEmail(newemail , oldemail,ic) =>    "${baseUrlapilv2}forgot/password?ic_number=${ic}&new_email=${newemail}";

  //===================================dropdown menu====================//
  static const String  gender =            "${baseUrlapilv2}gender";
  static const String  nation =            "${baseUrlapilv2}nation";
  static const String  religion =          "${baseUrlapilv2}religion";
  static const String  businesstype =      "${baseUrlapilv2}business/type";
  static const String  businessactivity =  "${baseUrlapilv2}business/activity";
  static const String  state =             "${baseUrlapilv2}state";
  static const String  city =              "${baseUrlapilv2}city";
  static const String  parliament =        "${baseUrl}getParliament";
  static const String  dun =               "${baseUrl}getDun";
  static const String  bpt =               "${baseUrlapilv2}pbt";
  static const String  status =            "${baseUrlapilv2}maritial/status";
  static const String  bumiputra =          "${baseUrlapilv2}status/native";
  static const String  tamu =              "${baseUrlapilv2}tamu/desa";
  static const String  subaktivity =        "${baseUrlapilv2}sub/business/activity";
  static const String  education =          "${baseUrlapilv2}education/list";
  static const String  study =              "${baseUrlapilv2}study/list";


  ///===========================sijil================================/
  static  String  imageSijil(nosijil) =>    "${baseUrlapilv2}sijil/print/$nosijil";
  static const String  noSijil =            "${baseUrlapilv2}sijil/generate";


  ///===========================payment===============================//
  static const String  getpackage =         "${baseUrlapiv3}get/package?is_general=true";
  static const String  postpayment =        "${baseUrlapiv3}create/payment";

  //============================news==================================//
  static  String  getdetailNews(slung) =>    "${baseUrlapilv2}news?slug=$slung";
  static const String  getNews =             "${baseUrlapilv2}news";


  ///=============================rikod===================================//
  static const String  getProduct =             "${baseUrlapiv3}getProducts";
  static const String  getCategory =            "${baseUrlapiv3}getCategory";
  static const String  postTransaction =        "${baseUrlapidatappk}transaction";
  static const String  getpdfTransaction =      "${baseUrlapidatappk}transactionByIdUser";
  static const String  getdetailTransaction =   "${baseUrlapidatappk}transactionById";
  static const String  updateTransaction =      "${baseUrlapidatappk}updateTransaction";
  static const String  postBankAccount =        "${baseUrlapidatappk}updateCompany";
  static const String  checkAccountRikod =      "${baseUrlapidatappk}checkStatusUser";
  static const String  renewalAccountRikod =    "${baseUrlapiv3}create/payment";
  static const String  checkPackageRikod =      "${baseUrlapiv3}checkUserPackage";
  static const String  getCompany =             "${baseUrlapidatappk}companyById";
  static const String  getCategoryCompany =             "${baseUrlapidatappk}getCategoryCompany";
  static const String  getCountryCompany =             "${baseUrlapidatappk}getCountry";
  static const String  getStateCompany =             "${baseUrlapidatappk}getState";
  static const String  getCityCompany =             "${baseUrlapidatappk}getCity";
  static const String  updateCompany =             "${baseUrlapidatappk}updateCompany";
  static  String  getPdf(id) =>                 "${baseUrl2}transaction_mobile/pdf/$id?is_rikod=1";

  //=================================product==============================/
  static const String  getProductList =     "${baseUrlapiv3}getProducts";
  static const String  postProductList =     "${baseUrlapidatappk}createProduct";
  static const String  updateProductList =     "${baseUrlapiv3}updateProduct";

  //=================================category==============================/
  static const String  getCategoryList =     "${baseUrlapiv3}getCategory";
  static const String  postCategoryList =     "${baseUrlapiv3}createCategory";
  static const String  updateCategoryList =     "${baseUrlapiv3}updateCategory";

  ///=============================costumer===================================//
  static const String  getCostumer =         "${baseUrlapiv3}customer";
  static const String  postCostumer =        "${baseUrlapiv3}customer";
  static const String  searchCostumer =      "${baseUrlapiv3}customer/search";
  static const String  updateCostumer =      "${baseUrlapiv3}customer/update";


  ///==========================course=======================================//
static const String  getListCourse =           "${baseUrlapilv2}course";
static const String  postPaymentCourse =       "${baseUrlapilv2}course/payment";
static  String  getDetailCourse(id) =>         "${baseUrlapilv2}course?id_course=$id";

  ///==========================mesej & notifikasi=======================================//
  static const String  getListMesej =           "${baseUrlapilv2}messej";


 ///==========================renewal=======================================//
  static const String  checkRenewal =          "${baseUrlapilv2}renewal/check-status";
  static const String  getDetailRenewal =      "${baseUrlapilv2}renewal/detail";
  static const String  postRenewal =           "${baseUrlapilv2}renewal/create-payment";

  ///========================mybazzar========================================//
  static const String  getProductBazzar =             "${baseUrlapiv4}products";
  static  String  getDetailProductBazzar(id) =>       "${baseUrlapiv4}products/${id}";
  static  String  getDetailCategoryBazzar(id) =>      "${baseUrlapiv4}categories/${id}";
  static const String  postProductBazzar =            "${baseUrlapiv4}products";
  static const String  postCategoryBazzar =           "${baseUrlapiv4}categories";
  static  String  updateProductBazzar(id) =>          "${baseUrlapiv4}products/${id}";
  static  String  deleteProductBazzar(id) =>          "${baseUrlapiv4}products/${id}";
  static  String  updateCategoryBazzar(id) =>         "${baseUrlapiv4}categories/${id}";
  static  String  deleteCategoryBazzar(id) =>         "${baseUrlapiv4}categories/${id}";
  static  String  getBusiness(id) =>                  "${baseUrlapiv4}business?id_user=${id}";
  static  String  postBusiness(id) =>                  "${baseUrlapiv4}business/store?id_user=${id}";
  static const String  getCategoryBusiness =           "${baseUrlapiv4}business/categories";
  static const String  getActivityBusiness =           "${baseUrlapiv4}business/activities";
  static const String  getBanners =                    "${baseUrlapiv4}banners/active";


}