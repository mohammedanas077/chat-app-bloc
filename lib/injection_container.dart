import 'features/chat/data/datasources/mock_chat_remote_data_source.dart';
import 'package:get_it/get_it.dart';
import 'features/chat/data/datasources/chat_remote_data_source.dart';
import 'features/chat/data/repositories/chat_repository_impl.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/view/bloc/chat_bloc.dart';

// Create a global instance of GetIt
final sl = GetIt.instance;

/// Initializes and registers all the app's dependencies.
/// This function sets up the service locator for the entire application.
void init() {
  // BLoCs
  // We register BLoC as a 'factory'. This means a new instance
  // will be created every time it's requested from the service locator.
  // This is ideal for BLoCs that manage the state of a single screen.
  sl.registerFactory(
    () => ChatBloc(
      chatRepository: sl(), // get_it will automatically find the registered ChatRepository
    ),
  );

  // Repositories
  // We register the repository as a 'lazySingleton'. This means a single
  // instance will be created the first time it's requested, and that same
  // instance will be reused in subsequent requests.
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      remoteDataSource: sl(), // get_it finds the registered remote data source
    ),
  );

  // Data Sources
  // We also register the data source as a 'lazySingleton' because we typically
  // only need one instance of our WebSocket connection manager throughout the app.
  sl.registerLazySingleton<ChatRemoteDataSource>(
    //() => ChatRemoteDataSourceImpl(),
    () => MockChatRemoteDataSource(),
  );
}