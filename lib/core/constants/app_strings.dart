/// Static string constants used across the app.
/// Keep all user-facing copy here so it's easy to localize later.
class AppStrings {
  AppStrings._();

  static const appName = 'SwiftBite';
  static const appTagline = 'Food delivered fast';

  // ── Auth ──
  static const signIn = 'Sign in';
  static const signUp = 'Create account';
  static const signOut = 'Sign out';
  static const forgotPassword = 'Forgot password?';
  static const continueWithGoogle = 'Continue with Google';
  static const dontHaveAccount = "Don't have an account?";
  static const alreadyHaveAccount = 'Already have an account?';

  // ── Roles ──
  static const roleCustomer = 'customer';
  static const roleOwner = 'restaurant_owner';
  static const roleRider = 'rider';

  // ── Generic ──
  static const retry = 'Retry';
  static const cancel = 'Cancel';
  static const confirm = 'Confirm';
  static const somethingWentWrong = 'Something went wrong';
  static const noInternetConnection = 'No internet connection';

  // ── Order statuses (must match Firestore `status` field exactly) ──
  static const statusPlaced = 'placed';
  static const statusConfirmed = 'confirmed';
  static const statusPreparing = 'preparing';
  static const statusReady = 'ready';
  static const statusPickedUp = 'picked_up';
  static const statusDelivered = 'delivered';
  static const statusCancelled = 'cancelled';

  // ── Payment methods ──
  static const paymentKhalti = 'khalti';
  static const paymentEsewa = 'esewa';
  static const paymentCash = 'cash';
}

/// Centralized spacing & sizing constants — keeps padding/margins consistent
/// across every screen instead of hardcoding magic numbers everywhere.
class AppSizes {
  AppSizes._();

  // Padding
  static const double paddingXs = 4;
  static const double paddingSm = 8;
  static const double paddingMd = 12;
  static const double paddingLg = 16;
  static const double paddingXl = 24;

  // Border radius
  static const double radiusSm = 6;
  static const double radiusMd = 10;
  static const double radiusLg = 14;
  static const double radiusXl = 20;
  static const double radiusPill = 999;

  // Icon sizes
  static const double iconSm = 16;
  static const double iconMd = 22;
  static const double iconLg = 28;

  // Component heights
  static const double buttonHeight = 48;
  static const double inputHeight = 48;
  static const double bottomNavHeight = 64;
  static const double appBarHeight = 56;

  // Border widths
  static const double borderThin = 0.5;
  static const double borderDefault = 1;
  static const double borderThick = 1.5;
}

/// Route path constants — used by GoRouter and for `context.go(...)` calls.
/// Keeping these as constants avoids typos in route strings scattered
/// across the codebase.
class RouteNames {
  RouteNames._();

  // ── Shared / Auth ──
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';

  // ── Customer ──
  static const customerHome = '/customer/home';
  static const restaurantDetail = '/customer/restaurant/:id';
  static const explore = '/customer/explore';
  static const cart = '/customer/cart';
  static const checkout = '/customer/checkout';
  static const addressPicker = '/customer/address-picker';
  static const tracking = '/customer/tracking/:orderId';
  static const orderHistory = '/customer/orders';
  static const profile = '/customer/profile';
  static const savedAddresses = '/customer/addresses';
  static const notifications = '/customer/notifications';
  static const review = '/customer/review/:orderId';

  // ── Restaurant Owner ──
  static const registerRestaurant = '/owner/register';
  static const ownerDashboard = '/owner/dashboard';
  static const ownerOrders = '/owner/orders';
  static const menuManagement = '/owner/menu';
  static const addMenuItem = '/owner/menu/add';
  static const ownerEarnings = '/owner/earnings';
  static const restaurantSettings = '/owner/settings';

  // ── Rider ──
  static const riderHome = '/rider/home';
  static const activeDelivery = '/rider/delivery/:orderId';
  static const riderEarnings = '/rider/earnings';
  static const riderProfile = '/rider/profile';
}