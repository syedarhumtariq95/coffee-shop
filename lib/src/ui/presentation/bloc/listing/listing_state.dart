part of 'listing_bloc.dart';

@immutable
sealed class ListingState {}

class ListingInitial extends ListingState {}

class ListingLoading extends ListingState {}

class ListingLoaded extends ListingState {
  final List<ListingModel> listings;
  ListingLoaded(this.listings);
}

class ListingError extends ListingState {
  final String message;

  ListingError(this.message);
}
