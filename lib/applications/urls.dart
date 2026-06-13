class Urls {
  static const String baseUrl =
      'https://task.teamrabbil.com/api/v1';

  static String registration = '$baseUrl/registration';

  static String login = '$baseUrl/login';

  static String createTask = '$baseUrl/createTask';

  static String profileUpdate = '$baseUrl/profileUpdate';

  static String taskStatusCount =
      '$baseUrl/taskStatusCount';

  static String listTaskByStatus(String status) =>
      '$baseUrl/listTaskByStatus/$status';

  static String updateTaskStatus(
      String id,
      String status,
      ) =>
      '$baseUrl/updateTaskStatus/$id/$status';

  static String deleteTask(String id) =>
      '$baseUrl/deleteTask/$id';

  static String verifyEmail(String email) =>
      '$baseUrl/RecoverVerifyEmail/$email';

  static String verifyOtp(
      String email,
      String otp,
      ) =>
      '$baseUrl/RecoverVerifyOTP/$email/$otp';

  static String resetPassword =
      '$baseUrl/RecoverResetPass';
}