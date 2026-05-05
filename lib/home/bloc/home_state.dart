
import 'package:equatable/equatable.dart';

import '../../model/post_model.dart';

abstract class HomeState extends Equatable {

  @override
  // TODO: implement props
  List<Object> get props => [];
}

class PostInitial extends HomeState {}
class PostLoading extends HomeState {}
class PostLoaded extends HomeState {

  final List<Post> posts;
  PostLoaded(this.posts);

  @override
  // TODO: implement props
  List<Object> get props => [posts];
}

class PostError extends HomeState {

  final String message;
  PostError(this.message);

  @override
  // TODO: implement props
  List<Object> get props => [message];
}