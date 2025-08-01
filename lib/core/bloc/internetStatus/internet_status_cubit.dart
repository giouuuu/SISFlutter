// import 'dart:async';

// import 'package:equatable/equatable.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
// import 'package:lending_app/features/auth/domain/usecases/revalidate_token_usecase.dart';

// part 'internet_status_state.dart';

// class InternetStatusCubit extends Cubit<InternetStatusState> {
//   final InternetConnection _internetConnection;
//   late StreamSubscription<InternetStatus> _internetCheckerSubscription;
//   final RevalidateTokenUsecase _revalidateTokenUsecase;

//   InternetStatusCubit({required InternetConnection internetConnection, required RevalidateTokenUsecase revalidateTokenUsecase,})
//     : _internetConnection = internetConnection,
//       _revalidateTokenUsecase = revalidateTokenUsecase,
//       super(InternetStatusInitial()) {
//     monitorInternetConnection();
//   }

//   void monitorInternetConnection() async{
//     _internetCheckerSubscription = _internetConnection.onStatusChange.listen((
//       status,
//     ) {
//       switch (status) {
//         case InternetStatus.connected:
//           emit(VerifyInternetConnectionState(true));
//           break;
//         case InternetStatus.disconnected:
//           emit(VerifyInternetConnectionState(false));
//           break;
//       }
//     });
//   }

//   Future<void> verifyInternetConnection() async {
//     bool isConnected = await _internetConnection.hasInternetAccess;

//     emit(VerifyInternetConnectionState(isConnected));
//   }

//   @override
//   Future<void> close() {
//     _internetCheckerSubscription.cancel(); // Cancel subscription when closing
//     return super.close();
//   }
// }
