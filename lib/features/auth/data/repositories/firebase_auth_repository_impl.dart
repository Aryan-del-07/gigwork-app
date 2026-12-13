import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';

class FirebaseAuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource _dataSource;

  FirebaseAuthRepositoryImpl(this._dataSource);

  @override
  Stream<AppUser?> authStateChanges() => _dataSource.authStateChanges();

  @override
  AppUser? get currentUser => _dataSource.currentUser;

  @override
  Future<AppUser> signIn({required String email, required String password}) {
    return _dataSource.signIn(email: email, password: password);
  }

  @override
  Future<AppUser> register({required String email, required String password}) {
    return _dataSource.register(email: email, password: password);
  }

  @override
  Future<void> signOut() => _dataSource.signOut();
}
