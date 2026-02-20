import 'package:bloc/bloc.dart';
import 'package:coffee_shop_ui/src/ui/presentation/resources/listing/listing_repository.dart';
import 'package:meta/meta.dart';

import '../../../models/lisitng/listing_model.dart';

part 'listing_event.dart';
part 'listing_state.dart';

class ListingBloc extends Bloc<ListingEvent, ListingState> {
  final repository = ListingRepository();
  ListingBloc() : super(ListingInitial()) {
    on<FetchProducts>((event, emit) async {
      emit(ListingLoading());

      try {
        final products = await repository.fetchProducts();

        emit(ListingLoaded(products));
      } catch (e) {
        emit(ListingError(e.toString()));
      }
    });
  }
}
