import 'dart:async';

import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:meta/meta.dart';
import 'package:bloc_stuff/Exceptions/unknown_error_exception.dart';

part 'trust_company_event.dart';

part 'trust_company_state.dart';

class TrustCompanyBloc extends BaseBloc<BaseEvent, BaseState> {
  final ApiController<Company> _api = ApiController<Company>('company/mine?not_trusted=true', fromJson: (json) => Company.fromJson(json));

  TrustCompanyBloc() : super(LoadingData()) {
    on<Load>(
      (event, emit) async {
        emit(LoadingData());
        List<Company>? companies = await _api.list();
        emit(CompanyLoaded(companies));
      },
    );
    on<TrustCompany>((event, emit) async {
      try {
        var res = await ApiController.post('trust-company/${event.id}');
        if (res['success']) {
          emit(Loaded(null));
        }
      } catch (e) {
        if (e is UnknownErrorException) {
          emit(DialogError(e.error.response.data['message']));
        } else {
          throw e;
        }
      }
    });
  }
}
