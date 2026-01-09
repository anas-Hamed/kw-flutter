import 'dart:async';
import 'package:bloc_stuff/ApiControllers/api_controller.dart';
import 'package:bloc_stuff/BaseBloc/base_bloc.dart';
import 'package:explorer_app/Models/Company.dart';
import 'package:explorer_app/Models/CompanyRequest.dart';
import 'package:dio/dio.dart';
import 'package:bloc_stuff/Exceptions/unknown_error_exception.dart';
import 'package:easy_localization/easy_localization.dart';

part 'company_events.dart';

class CompanyBloc extends BaseBloc<BaseEvent, BaseState> {
  final ApiController<Company> _api = ApiController<Company>('company', fromJson: (json) => Company.fromJson(json));
  int offset = 0;
  int limit = 12;

  CompanyBloc() : super(LoadingData()) {
    on<LoadAll>(
      (event, emit) async {
        try {
          emit(LoadingData());
          offset = 0;
          this._api.data = {...this._api.data, "offset": offset, 'limit': limit, ...event.data};
          List<Company>? companies = await _api.list();
          emit(Loaded(companies));
        } catch (e) {
          emit(LoadingError());
        }
      },
    );
    on<Load>(
      (event, emit) async {
        emit(LoadingData());
        try {
          Company? company = await _api.show(event.data);
          emit(Loaded(company));
        } catch (e) {
          emit(LoadingError());
        }
      },
    );
    on<LoadMore>(
      (event, emit) async {
        emit(LoadingMore());
        try {
          offset += limit;
          this._api.data = {...this._api.data, "offset": offset, 'limit': limit};
          List<Company>? companies = await this._api.list();
          emit(Loaded(companies));
        } catch (e) {
          print(e);
          emit(LoadingError());
        }
      },
    );

    on<CreateCompany>((event, emit)async {
      try {
        var data = await event.data.toFormData();
        var res = await ApiController.post('company',
            query: data,
            options: Options(headers: {
              'Content-Type': 'multipart/form-data',
            }));
        if (res['success']) {
          emit( Loaded(null));
        } else {
          throw UnknownErrorException(message: 'unexpected_error'.tr());
        }
      } catch (e) {
        throw e;
      }
    },);

    on<UpdateCompany>((event, emit)async {
      try {
        var data = await event.data.toFormData();
        var res = await ApiController.post('company/update/${event.data.id}',
            query: data,
            options: Options(headers: {
              'Content-Type': 'multipart/form-data',
            }));
        if (res['success']) {
          emit(Loaded(null)) ;
        } else {
          throw UnknownErrorException(message: 'unexpected_error'.tr());
        }
      } catch (e) {
        throw e;
      }
    },);
  }


}
