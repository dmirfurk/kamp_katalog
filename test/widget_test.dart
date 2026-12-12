import 'package:flutter_test/flutter_test.dart';
import 'package:kamp_katalog/models/product.dart';
import 'package:kamp_katalog/utils/format.dart';

void main() {
  test('Product fromJson / toJson', () {
    final json = {
      'id': 1,
      'name': 'Pusula',
      'category': 'Ekipman',
      'price': 189,
      'tagline': 'Yolunu bul',
      'description': 'Klasik pusula',
      'image': 'assets/images/urun_12.jpg',
      'specs': {'Ağırlık': '35 g'},
    };

    final product = Product.fromJson(json);
    expect(product.price, 189.0);
    expect(product.toJson()['name'], 'Pusula');
  });

  test('Fiyat formatı', () {
    expect(formatPrice(1850), '1.850 ₺');
    expect(formatPrice(189), '189 ₺');
  });
}
