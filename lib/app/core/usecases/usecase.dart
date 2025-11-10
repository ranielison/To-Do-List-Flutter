abstract class UseCase<ReturnedType, Params> {
  ReturnedType call(Params params);
}

/// Class to handle when useCase don't need params
class NoParams {}
