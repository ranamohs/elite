class EndPoints {
  static const String createFromCart = '/create-from-cart';
  static String getOrderInvoice(int id) => '/orders/$id/get-invoice';
  static const String receivedRequests = '/recived-requests';
  static const String suspendedRequests = '/suspended-requests';
  static String suspendRequest(int id) => '/orders/$id/suspend';
  static String resumeRequest(int id) => '/orders/$id/unsuspend';
  static const String startedRequests = '/started-requests';
  static const String completedUnpaidRequests = '/completed-unpaid-requests';
  static const String technicalOrders = '/orders';
  static String requestNewPayment(int id) => '/orders/$id/request-new-payment';
  static String completeAssignedRequest(int id) => '/orders/$id/complete';
  static String startAssignedRequest(int id) => '/orders/$id/start';
  static String receiveAssignedRequest(int id) => '/orders/$id/receive';
  static String declineAssignedRequest(int id) => '/orders/$id/decline';
  static const String assignedRequests = '/assigned-requests';
  static const String technicalRegister = '/technicians/register';
  static const String subscribe = '/subscribe';
  static const String maintenanceContracts = '/maintenance-contracts';
  static String maintenanceContractDetails(int id) =>
      '/maintenance-contracts/$id';
  static String orderHistoryDetails(int id) => '/orders/history/$id';
  static const String ordersHistory = '/orders/history';
  static const String minusFromCart = '/cart/minusFromCart';
  static String removeCartItem(int id) => '/cart/$id';
  static const String addToCart = '/cart/addToCart';
  static String serviceRequest(int id) => '/services/$id/request';
  static String categoryProducts(int id) => '/$id/products';
  static String categoryServices(int id) => '/$id/services';
  static const String baserUrl = "https://elitefm-eg.online/api";

  static const String imageBaseUrl = 'https://elitefm-eg.online';
  static const String banners = "/banners";
  static const String categories = "/main-categories";
  static const String offers = "/offers";

  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String deleteAccount = "/profile/delete";
  static const String logout = "/logout";
  static const String updateProfile = "/profile/update";
  static const String aboutUs = '/general/default-pages/about-us';
  static const String privacyPolicy = '/general/default-pages/privacy-policy';
  static const String termsAndConditions =
      '/general/default-pages/terms-and-conditions';
  static const String contactUs = '/contact-requests';
  static const String defaultPage = '/general/default-pages/';
  static const String toggleWishlist = '/wishlist/toggle';
  static const String addReview = '/addReview';

  static const String register = "/register";
  static const String login = "/login";
}

class ApiKey {
  static const String currency = 'currency';
  static const String description = 'description';
  static const String duration = 'duration';
  static const String features = 'features';
  static const String original = 'original';
  static const String price = 'price';
  static const String unit = 'unit';
  static const String value = 'value';
  static const String data = "data";
  static const String id = "id";
  static const String name = "name";
  static const String ar = "ar";
  static const String en = "en";
  static const String url = "url";
  static const String image = "image";
  static const String links = "links";
  static const String first = "first";
  static const String last = "last";
  static const String prev = "prev";
  static const String next = "next";
  static const String meta = "meta";
  static const String currentPage = "current_page";
  static const String from = "from";
  static const String lastPage = "last_page";
  static const String label = "label";
  static const String active = "active";
  static const String path = "path";
  static const String perPage = "per_page";
  static const String to = "to";
  static const String total = "total";
  static const String phoneNumber = 'phone';
  static const String email = 'email';
  static const String password = 'password';
  static const String passwordConfirmation = 'password_confirmation';
  static const String token = "token";
  static const String message = "message";
  static const String errors = "errors";
  static const String status = "status";
  static const String subject = 'subject';
  static const String user = "user";
  static const String avatar = "avatar";
  static const String phone = "phone";
  static const String payload = 'payload';
  static const String body = 'body';
  static const String shopId = 'shop_id';
  static const String rating = 'rating';
  static const String comment = 'comment';
}

class Params {
  static const String page = 'page';
  static const String authorization = 'authorization';
  static const String bearer = 'Bearer';
}
