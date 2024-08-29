class TimeUtils {
  // 获取当前时间段：上午、下午或晚上
  static String getTimeOfDay() {
    final now = DateTime.now();
    final hour = now.hour;

    if (hour >= 6 && hour < 12) {
      return '上午好'; // Morning
    } else if (hour >= 12 && hour < 18) {
      return '下午好'; // Afternoon
    } else {
      return '晚上好'; // Evening or Night
    }
  }
}
