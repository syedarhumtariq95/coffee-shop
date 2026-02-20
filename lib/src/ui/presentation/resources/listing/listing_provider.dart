import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_shop_ui/src/ui/models/lisitng/listing_model.dart';

class ListingProvider {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<ListingModel>> fetchProducts() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('listings').get();
      return snapshot.docs
          .map(
            (doc) => ListingModel.fromJSON(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to load products');
    }
  }

  Future<ListingModel> fetchProductsById(String id) async {
    final doc = await FirebaseFirestore.instance
        .collection('listings')
        .doc(id)
        .get();

    if (!doc.exists || doc.data() == null) {
      throw Exception("Product not found");
    }

    return ListingModel.fromJSON(doc.data() as Map<String, dynamic>, doc.id);
  }
}
