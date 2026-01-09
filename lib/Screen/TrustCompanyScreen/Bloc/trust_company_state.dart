part of 'trust_company_bloc.dart';


abstract class TrustCompanyState extends BaseState {}

class CompanyLoaded extends TrustCompanyState {
  var data;

  CompanyLoaded(this.data);
}
