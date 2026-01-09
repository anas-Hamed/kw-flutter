part of 'company_bloc.dart';
class LoadCategories extends BaseEvent {}
class Updated extends BaseState {}
class CreateCompany extends BaseEvent {
  final CompanyRequest data;
  CreateCompany(this.data);
}
class UpdateCompany extends BaseEvent {
  final CompanyRequest data;
  UpdateCompany(this.data);
}

class CategoriesLoaded extends BaseState {
  var data;

  CategoriesLoaded(this.data);
}