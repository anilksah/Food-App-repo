class ApiConstants {
  ApiConstants._();
  
  // Base endpoints
  static const String auth = '/auth';
  static const String restaurants = '/restaurants';
  static const String menu = '/menu';
  static const String orders = '/orders';
  static const String users = '/users';
  
  // Auth endpoints
  static const String sendOtp = '$auth/send-otp';
  static const String verifyOtp = '$auth/verify-otp';
  static const String logout = '$auth/logout';
  
  // Restaurant endpoints
  static const String searchRestaurants = '$restaurants/search';
  static const String restaurantDetails = '$restaurants/:id';
  static const String restaurantMenu = '$restaurants/:id/menu';
  
  // Order endpoints
  static const String placeOrder = '$orders/place';
  static const String orderDetails = '$orders/:id';
  static const String orderHistory = '$orders/history';
  static const String trackOrder = '$orders/:id/track';
  static const String cancelOrder = '$orders/:id/cancel';
  
  // User endpoints
  static const String profile = '$users/profile';
  static const String updateProfile = '$users/profile/update';
  static const String addresses = '$users/addresses';
}

class AppConstants {
  AppConstants._();
  
  // App info
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 10);
  
  // Location
  static const double defaultLatitude = 26.7288;  // Janakpur
  static const double defaultLongitude = 85.9266;
  static const double searchRadiusKm = 10.0;
  
  // Order
  static const double minimumOrderAmount = 100.0; // NPR
  static const double deliveryFee = 50.0; // NPR
  static const double taxRate = 0.13; // 13% VAT
  
  // Cache
  static const Duration cacheExpiry = Duration(hours: 1);
}

class AssetConstants {
  AssetConstants._();
  
  // Images
  static const String logo = 'assets/images/logo.png';
  static const String placeholder = 'assets/images/placeholder.png';
  static const String emptyCart = 'assets/images/empty_cart.png';
  static const String noOrders = 'assets/images/no_orders.png';
  
  // Icons
  static const String foodIcon = 'assets/icons/food.svg';
  static const String deliveryIcon = 'assets/icons/delivery.svg';
  static const String locationIcon = 'assets/icons/location.svg';
}
