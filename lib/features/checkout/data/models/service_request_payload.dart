import 'order_draft.dart';

class ServiceRequestPayload {
  final List<int> serviceIds;

  // Adding an existing service increments its quantity on the server.
  Set<int> missingServices(dynamic response) {
    final cart = response is Map && response['status'] == true
        ? response['cart']
        : null;
    final items = cart is Map ? cart['items'] : null;
    if (items is! List) throw const FormatException('invalidCartResponse');
    final missing = serviceIds.toSet();
    for (final item in items) {
      final service = item is Map ? item['service'] : null;
      if (item is! Map ||
          item['product'] != null ||
          item['quantity'] != 1 ||
          service is! Map ||
          !missing.remove(service['id'])) {
        throw const FormatException('serviceCartConflict');
      }
    }
    return missing;
  }

  final Map<String, dynamic> fields;
  final List<String> photos;
  const ServiceRequestPayload({
    required this.serviceIds,
    required this.fields,
    required this.photos,
  });
  factory ServiceRequestPayload.fromOrder(OrderDraft order) {
    final services = order.items;
    final ids = services.map((item) => item.id).toSet();
    final appointment = order.appointment;
    if (services.isEmpty ||
        ids.length != services.length ||
        services.any((item) =>
            item.isProduct || item.id <= 0 || order.quantities[item.key] != 1) ||
        appointment == null ||
        !appointment.isAfter(DateTime.now())) {
      throw const FormatException('invalidServiceSelection');
    }
    if (order.description.length > 500 ||
        (order.address?.details.length ?? 0) > 255) {
      throw const FormatException('orderDetailsTooLong');
    }
    String pad(int value) => value.toString().padLeft(2, '0');
    return ServiceRequestPayload(
      serviceIds: List.unmodifiable(ids),
      fields: {
        'date':
        '${appointment.year}-${pad(appointment.month)}-${pad(appointment.day)} ${pad(appointment.hour)}:${pad(appointment.minute)}',
        if (order.description.trim().isNotEmpty)
          'notes': order.description.trim(),
        if (order.address != null) 'address': order.address!.details,
        if (order.address?.latitude != null)
          'latitude': order.address!.latitude,
        if (order.address?.longitude != null)
          'longitude': order.address!.longitude,
      },
      photos: List.unmodifiable(order.photos),
    );
  }
}
