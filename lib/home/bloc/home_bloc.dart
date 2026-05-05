import 'package:asign/repository/repo.dart';
import 'package:bloc/bloc.dart';
import 'home_event.dart';
import 'home_state.dart';


class HomeBloc extends Bloc<HomeEvent, HomeState> {
 final ApiRepository repository;

 HomeBloc(this.repository) : super(PostInitial()){
   on<FetchPosts>((event,emit) async{
     emit(PostLoading());

     try{
       final posts=await repository.fetchPosts();
       emit(PostLoaded(posts));
     }catch(e){
       emit(PostError(e.toString()));
     }
   });
 }
}
