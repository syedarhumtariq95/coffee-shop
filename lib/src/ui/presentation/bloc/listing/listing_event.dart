part of 'listing_bloc.dart';

@immutable
sealed class ListingEvent {}

class FetchProducts extends ListingEvent {}
