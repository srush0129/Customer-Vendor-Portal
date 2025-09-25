class AppConstants {
  //Account Lock Time
  static const accountLockTime = 180;
  static const maxLoginAttempts = 5;

  static const maxCartLimit = 500;
  static const dateFormat = "yyyy-MM-dd";

  //RegEx
  static const onlyNumbers = r"[0-9]";
  static const onlyLetters = r"^[a-zA-Z. ]*$";
  static const mailFormat =
      r"([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,3})";
  static const mobileNo = r"[6-9]\d{9}";
  static const upperCase = r"[A-Z]";
  static const specialChar = r"[!#$%&'()*+,\-./:;<=>?@[\\\]^_`{|}~]";
  static const firmName = r"[a-zA-Z0-9,-/. ]*";
  static const address = r"[a-zA-Z0-9,-/. ]*";
  static const panNo = r"([a-zA-Z]){5}([0-9]){4}([a-zA-Z]){1}?";
  static const gstNo =
      r"([0][1-9]|[1-2][0-9]|[3][0-7])([a-zA-Z]{5}[0-9]{4}[a-zA-Z]{1}[1-9a-zA-Z]{1}[zZ]{1}[0-9a-zA-Z]{1})+";
  static const bankAc = r"[A-Za-z0-9]*";
  static const ifsc = r"[A-Z]{4}0[A-Z0-9]{6}";
  static const moreDot = r"(?!.*?\.\.)";
  static const username = r"^[a-z0-9_\.]+$";

  //Fonts
  static const fontFamily = 'Inter';

}
