// Base UseCase interface for Clean Architecture
abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}

// Parameterless UseCase
abstract class UseCaseNoParams<Type> {
  Future<Type> call();
}

// Empty parameters class
class NoParams {
  const NoParams();
}

