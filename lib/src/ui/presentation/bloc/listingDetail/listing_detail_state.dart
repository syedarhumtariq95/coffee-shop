part of 'listing_detail_bloc.dart';

@immutable
sealed class ListingDetailState {}

final class ListingDetailInitial extends ListingDetailState {}

class ListingDetailLoading extends ListingDetailState {}

class ListingDetailLoaded extends ListingDetailState {
  final ListingModel product;

  ListingDetailLoaded(this.product);
}

class ListingDetailError extends ListingDetailState {
  final String message;

  ListingDetailError(this.message);
}

