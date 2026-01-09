part of 'trust_company_bloc.dart';

@immutable
abstract class TrustCompanyEvent extends BaseEvent {}
class TrustCompany extends TrustCompanyEvent {
  final int id;
  TrustCompany(this.id);
}
