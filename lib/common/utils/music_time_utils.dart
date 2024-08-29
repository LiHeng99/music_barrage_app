class MusicTimeUtils {
  // 秒转为分钟和秒
  static formatSeconds(int seconds) {
    int minutes = seconds ~/ 60; // 整除，得到分钟数
    int remainingSeconds = seconds % 60; // 取余，得到剩余的秒数
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

// 秒转为时分秒
  static String formatDuration(int seconds) {
    int hours = seconds ~/ 3600; // 整除，得到小时数
    int minutes = (seconds % 3600) ~/ 60; // 整除，得到分钟数
    int remainingSeconds = seconds % 60; // 取余，得到剩余的秒数
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

// 分钟转为秒
  static int minutesToSeconds(int minutes) {
    return minutes * 60;
  }

// 时转为秒
  static int hoursToSeconds(int hours) {
    return hours * 3600;
  }

// void main() {
//   int seconds = 125; // 示例秒数

//   String formattedTime = formatSeconds(seconds);
//   print('Formatted Time: $formattedTime'); // 输出: Formatted Time: 02:05

//   formattedTime = formatDuration(seconds);
//   print('Formatted Duration: $formattedTime'); // 输出: Formatted Duration: 00:02:05

//   int minutes = 3; // 示例分钟数
//   int convertedSeconds = minutesToSeconds(minutes);
//   print('$minutes minutes = $convertedSeconds seconds'); // 输出: 3 minutes = 180 seconds

//   int hours = 2; // 示例小时数
//   convertedSeconds = hoursToSeconds(hours);
//   print('$hours hours = $convertedSeconds seconds'); // 输出: 2 hours = 7200 seconds
// }
}
