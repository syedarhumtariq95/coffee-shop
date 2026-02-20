import 'package:coffee_shop_ui/src/ui/presentation/resources/listing/listing_provider.dart';

import '../../../models/lisitng/listing_model.dart';

class ListingRepository {
  final ListingProvider provider = ListingProvider();
  Future<List<ListingModel>> fetchProducts() => provider.fetchProducts();

  Future<ListingModel> fetchProductsById(String id) =>
      provider.fetchProductsById(id);
}
