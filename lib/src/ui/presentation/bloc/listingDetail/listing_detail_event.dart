part of 'listing_detail_bloc.dart';

@immutable
sealed class ListingDetailEvent {}

class FetchProductDetail extends ListingDetailEvent {
  final String docId;

  FetchProductDetail(this.docId);
}
