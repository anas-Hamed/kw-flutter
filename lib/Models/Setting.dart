class Setting{
  String? googlePlay,appleStore,email,phone,website,whatsapp,aboutUs,terms,privacy,instagram,linkedin,snapchat;
  static Setting? _instance;
  Setting._();

  static Setting? instance() {
    return _instance;
  }

  static init(Map setting) {
    if (_instance == null) {
      _instance = Setting._();
    }
    _instance!.googlePlay = setting['google_play'];
    _instance!.appleStore = setting['apple_store'];
    _instance!.email = setting['email'];
    _instance!.phone = setting['phone'];
    _instance!.website = setting['website'];
    _instance!.whatsapp = setting['whatsapp'];
    _instance!.aboutUs = setting['about_us'];
    _instance!.terms = setting['terms'];
    _instance!.privacy = setting['privacy'];
    _instance!.instagram = setting['instagram'];
    _instance!.linkedin = setting['linkedin'];
    _instance!.snapchat = setting['snapchat'];
  }


}