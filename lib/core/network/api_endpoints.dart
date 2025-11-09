/// API endpoint constants
class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://staging.chamberofsecrets.8club.co/v1';

  // Experiences
  static String getExperiences({bool active = true}) =>
      '$baseUrl/experiences?active=$active';
}

