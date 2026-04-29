enum ProductCategory {
  flower,
  preroll,
  bong,
  pipe,
  vap,
  grinders,
  cartridges,
  edibles,
  smoking,
}

enum OrderStatus {
  placed,
  processed,
  packed,
  outForDelivery,
  driverAssigned,
  delivered,
  cancelledByUser,
  cancelledBySeller,
  returned,
  refunded,
}

enum PaymentMode { paySwifter, cod, creditCard, debitCard, stripe }

enum DeliveryOption { now, schedule }

enum ProductCategories {
  cannabis,
  vegetable,
  personalCare,
  homeCare,
  drinks,
}

enum Role {
  user,
  driver,
  partner,
  deliveryCompany,
}

// Extension to help with converting the enum to string and vice versa
extension RoleExtension on Role {
  String get name => toString().split('.').last;

  static Role fromString(String roleString) {
    return Role.values.firstWhere(
      (role) => role.name == roleString,
      orElse: () =>
          Role.deliveryCompany, // Default to 'user' if no match is found
    );
  }
}

enum SnackbarType { success, error, warning, info }

// enum OrderStatus {
//   // User app statuses
//   placed, // Order placed by user
//   cancelled, // Order cancelled by the user

//   // Partner app statuses
//   accept,
//   preparing, // Order is being prepared by the partner
//   readyForPickup, // Order is ready for pickup by the driver --> show order to delivery company
//   pickedUpByDriver, // Order picked up by the driver from the partner

//   // Driver app statuses
//   outForDelivery, // Driver is en route for delivery
//   delivered, // Order has been delivered by the driver
// }

enum DateFilter {
  all,
  lastDay,
  lastWeek,
  lastMonth,
  lastYear,
}

enum AddressType {
  home,
  work,
  other,
}
