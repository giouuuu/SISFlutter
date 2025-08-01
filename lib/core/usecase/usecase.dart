import 'package:dartz/dartz.dart';
import 'package:flutter_kit/core/error/failure.dart';

abstract interface class Usecase<SuccessTypes, Params> {
  Future<Either<Failure, SuccessTypes>> call(Params param);
}

class Noparams {}
