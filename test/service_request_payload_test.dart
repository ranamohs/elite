import 'package:elite/features/category_catalog/data/models/catalog_model.dart';
import 'package:elite/features/checkout/data/models/order_draft.dart';
import 'package:elite/features/checkout/data/models/service_request_payload.dart';
import 'package:flutter_test/flutter_test.dart';

CatalogItem service(int id) => CatalogItem(
  id: id,
  name: const {},
  description: const {},
  price: 25,
  priceLabel: '',
  currency: 'EGP',
  image: '',
  isProduct: false,
);

OrderDraft draft(List<CatalogItem> items) => OrderDraft(
  items: items,
  quantities: {for (final item in items) item.key: 1},
)
  ..day = DateTime.now().add(const Duration(days: 2))
  ..timeMinutes = 600;

void main() {
  test('one appointment covers all selected services', () {
    final order = draft([service(5), service(2)]);
    final payload = ServiceRequestPayload.fromOrder(order);
    expect(payload.serviceIds, [5, 2]);
    expect(payload.fields['date'], endsWith(' 10:00'));
    expect(order.subtotal, 50);
  });

  test('single service remains valid', () {
    expect(ServiceRequestPayload.fromOrder(draft([service(3)])).serviceIds, [3]);
  });

  test('rejects empty and duplicate selections', () {
    expect(() => ServiceRequestPayload.fromOrder(draft([])), throwsFormatException);
    expect(
      () => ServiceRequestPayload.fromOrder(draft([service(1), service(1)])),
      throwsFormatException,
    );
  });
}
