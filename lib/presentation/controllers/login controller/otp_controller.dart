// import 'dart:async';

// import 'package:get/get.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';

// class OTPController extends GetxController {
//   var timer = 60.obs;
//   late Timer _resendTimer;

//   void verifyOtp(String code) {
//     Get.snackbar("Success", "OTP Verified: $code");
//   }

//   void verifyOtpManually() {
//     Get.snackbar("Manual", "You clicked Verify OTP");
//   }

//   void startTimer() {
//     _resendTimer = Timer.periodic(Duration(seconds: 1), (timer) {
//       if (this.timer.value > 0) {
//         this.timer.value--;
//       } else {
//         timer.cancel();
//       }
//     });
//   }

//   @override
//   void onInit() {
//     startTimer();
//     super.onInit();
//   }

//   @override
//   void onClose() {
//     _resendTimer.cancel();
//     super.onClose();
//   }
// }
import 'dart:async';
import 'package:get/get.dart';

class OTPController extends GetxController {
  var timer = 60.obs;
  late Timer _countdown;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    _countdown = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (this.timer.value > 0) {
        this.timer.value--;
      } else {
        _countdown.cancel();
      }
    });
  }

  void resendOtp() {
    timer.value = 60;
    startTimer();
    // Trigger resend logic here
  }

  void verifyOtp(String otp) {
    // Add API call or verification logic here
    if (otp == "123456") {
      Get.snackbar("Success", "OTP Verified");
    } else {
      Get.snackbar("Error", "Invalid OTP");
    }
  }

  @override
  void onClose() {
    _countdown.cancel();
    super.onClose();
  }
}
