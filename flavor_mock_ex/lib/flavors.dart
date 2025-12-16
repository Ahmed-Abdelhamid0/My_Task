
class  ENVs{
  static  String test=const String.fromEnvironment('ENV'); // built in method in dart to check for Environment value in configuration
  static bool isMockDev=test=='mock_dev';
  static bool isProd=test=='prod';

}