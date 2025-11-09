import 'package:equatable/equatable.dart';

class ExperienceEntity extends Equatable {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String imageUrl;
  final String iconUrl;
  final int order;

  const ExperienceEntity({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.imageUrl,
    required this.iconUrl,
    required this.order,
  });

  @override
  List<Object> get props => [id, name, tagline, description, imageUrl, iconUrl, order];
}

