class ApiConfig {
  ApiConfig._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.9.8.24:8000/api',
  );

  // Image generation endpoints
  static const String imageJobs = '$baseUrl/v1/image-jobs';
  static String imageJobDetail(String id) => '$baseUrl/v1/image-jobs/$id';

}
