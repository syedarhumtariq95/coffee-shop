import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../models/lisitng/listing_model.dart';
import '../../resources/listing/listing_repository.dart';

part 'listing_detail_event.dart';
part 'listing_detail_state.dart';

class ListingDetailBloc extends Bloc<ListingDetailEvent, ListingDetailState> {
  final repository = ListingRepository();
  ListingDetailBloc() : super(ListingDetailInitial()) {
    on<FetchProductDetail>((event, emit) async {
      emit(ListingDetailLoading());

      try {
        final product = await repository.fetchProductsById(event.docId);
        emit(ListingDetailLoaded(product));
      } catch (e) {
        emit(ListingDetailError(e.toString()));
      }
    });
  }
}
