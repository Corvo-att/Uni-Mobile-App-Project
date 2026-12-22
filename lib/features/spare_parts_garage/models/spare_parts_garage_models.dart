import 'package:material_ui/material_ui.dart';

/// Categories for filtering spare parts on the Spare Parts catalog screen.
enum SparePartCategory {
  all('All parts'),
  brakes('Brakes'),
  filters('Filters'),
  electrical('Electrical');

  const SparePartCategory(this.label);
  final String label;
}

/// Delivery options available during part ordering.
enum DeliveryMethod {
  delivery('Delivery', 'Fee confirmed by seller'),
  storePickup('Store pickup', 'Nasr City · Free');

  const DeliveryMethod(this.title, this.subtitle);
  final String title;
  final String subtitle;
}

/// Payment methods supported on the Checkout screen.
enum PaymentMethod {
  card('Add new card'),
  cash('Cash');

  const PaymentMethod(this.label);
  final String label;
}

/// Data model for a spare part listing and its seller details.
class SparePartItem {
  const SparePartItem({
    required this.id,
    required this.name,
    required this.brand,
    required this.packInfo,
    required this.compatibility,
    required this.priceEgp,
    required this.sellerName,
    required this.distanceKm,
    required this.rating,
    required this.reviewCount,
    required this.updatedAgo,
    required this.category,
    required this.partNumber,
    required this.condition,
    required this.position,
    required this.description,
    required this.sellerAddress,
    required this.sellerHours,
    required this.icon,
    this.inStock = true,
    this.isSellerVerified = true,
    this.fitsActiveVehicle = true,
    this.compatibleVehicles = const <String>[
      'Hyundai Elantra (2016–2020)',
      'Hyundai Accent RB (2017–2021)',
      'Kia Cerato (2016–2019)',
    ],
  });

  final String id;
  final String name;
  final String brand;
  final String packInfo;
  final String compatibility;
  final int priceEgp;
  final String sellerName;
  final double distanceKm;
  final double rating;
  final int reviewCount;
  final String updatedAgo;
  final SparePartCategory category;
  final String partNumber;
  final String condition;
  final String position;
  final String description;
  final String sellerAddress;
  final String sellerHours;
  final IconData icon;
  final bool inStock;
  final bool isSellerVerified;
  final bool fitsActiveVehicle;
  final List<String> compatibleVehicles;
}

/// Draft order passed from Part Info -> Order Delivery Details -> Checkout -> Order Placed.
class SparePartOrderDraft {
  const SparePartOrderDraft({
    required this.part,
    this.quantity = 1,
    this.deliveryMethod = DeliveryMethod.delivery,
    this.fullName = 'Omar Ali',
    this.mobileNumber = '010 0000 0000',
    this.areaCity = 'Nasr City, Cairo',
    this.streetBuilding = '12 Abbas El Akkad Street',
    this.floorApartment = 'Floor 3, Apartment 6',
    this.orderNotes = 'Please call before arriving.',
    this.paymentMethod = PaymentMethod.cash,
    this.applyPromoDiscount = true,
    this.orderNumber = '#TS-2048',
  });

  final SparePartItem part;
  final int quantity;
  final DeliveryMethod deliveryMethod;
  final String fullName;
  final String mobileNumber;
  final String areaCity;
  final String streetBuilding;
  final String floorApartment;
  final String orderNotes;
  final PaymentMethod paymentMethod;
  final bool applyPromoDiscount;
  final String orderNumber;

  double get subtotal => (part.priceEgp * quantity).toDouble();
  double get discount => applyPromoDiscount ? 60.70 : 0.0;
  double get deliveryFee =>
      deliveryMethod == DeliveryMethod.delivery ? 27.99 : 0.0;
  double get serviceFee => 26.50;
  double get totalAmount =>
      (subtotal - discount + deliveryFee + serviceFee).clamp(0.0, 999999.0);

  SparePartOrderDraft copyWith({
    SparePartItem? part,
    int? quantity,
    DeliveryMethod? deliveryMethod,
    String? fullName,
    String? mobileNumber,
    String? areaCity,
    String? streetBuilding,
    String? floorApartment,
    String? orderNotes,
    PaymentMethod? paymentMethod,
    bool? applyPromoDiscount,
    String? orderNumber,
  }) {
    return SparePartOrderDraft(
      part: part ?? this.part,
      quantity: quantity ?? this.quantity,
      deliveryMethod: deliveryMethod ?? this.deliveryMethod,
      fullName: fullName ?? this.fullName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      areaCity: areaCity ?? this.areaCity,
      streetBuilding: streetBuilding ?? this.streetBuilding,
      floorApartment: floorApartment ?? this.floorApartment,
      orderNotes: orderNotes ?? this.orderNotes,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      applyPromoDiscount: applyPromoDiscount ?? this.applyPromoDiscount,
      orderNumber: orderNumber ?? this.orderNumber,
    );
  }
}

/// Data model for a vehicle stored in My Garage.
class GarageVehicle {
  const GarageVehicle({
    required this.id,
    required this.name,
    required this.year,
    required this.fuelType,
    required this.transmission,
    required this.plateNumber,
    required this.odometerKm,
    this.isPrimary = false,
    this.roadsideAssistanceEnabled = true,
  });

  final String id;
  final String name;
  final int year;
  final String fuelType;
  final String transmission;
  final String plateNumber;
  final int odometerKm;
  final bool isPrimary;
  final bool roadsideAssistanceEnabled;

  String get specsSubtitle => '$year · $fuelType · $transmission';
  String get shortSubtitle => '$year · $plateNumber';
}

/// Data model for a service entry in Maintenance History.
class MaintenanceRecord {
  const MaintenanceRecord({
    required this.id,
    required this.serviceType,
    required this.dateLabel,
    required this.odometerKm,
    required this.workshopName,
    this.costEgp,
    this.notes,
  });

  final String id;
  final String serviceType;
  final String dateLabel;
  final int odometerKm;
  final String workshopName;
  final int? costEgp;
  final String? notes;
}

/// Default spare parts catalog matching the Tsl7tk design mockups.
const List<SparePartItem> defaultSpareParts = <SparePartItem>[
  SparePartItem(
    id: 'part-1',
    name: 'Front brake pads',
    brand: 'Bosch',
    packInfo: 'Set of 4',
    compatibility: 'Hyundai Elantra 2016–2020',
    priceEgp: 1250,
    sellerName: 'Al Noor Auto Parts',
    distanceKm: 2.4,
    rating: 4.8,
    reviewCount: 128,
    updatedAgo: 'Updated 15 min ago',
    category: SparePartCategory.brakes,
    partNumber: 'BP-EL16-F',
    condition: 'New',
    position: 'Front axle',
    description:
        'Front axle brake pad set for everyday driving. Check your vehicle and part number with the seller before requesting.',
    sellerAddress: 'Nasr City, Cairo',
    sellerHours: 'Open until 10:00 PM',
    icon: Icons.album_outlined,
  ),
  SparePartItem(
    id: 'part-2',
    name: 'Engine oil filter',
    brand: 'MANN-FILTER',
    packInfo: '1 piece',
    compatibility: 'Fits Elantra 2016–2020',
    priceEgp: 320,
    sellerName: 'Cairo Parts Center',
    distanceKm: 3.1,
    rating: 4.7,
    reviewCount: 96,
    updatedAgo: 'Updated 30 min ago',
    category: SparePartCategory.filters,
    partNumber: 'OF-MN20-E',
    condition: 'New',
    position: 'Engine bay',
    description:
        'High-efficiency spin-on oil filter designed to trap fine contaminants and protect engine components.',
    sellerAddress: 'Heliopolis, Cairo',
    sellerHours: 'Open until 11:00 PM',
    icon: Icons.filter_alt_outlined,
  ),
  SparePartItem(
    id: 'part-3',
    name: 'Iridium spark plugs',
    brand: 'NGK',
    packInfo: 'Set of 4',
    compatibility: 'Fits Elantra 2016–2020',
    priceEgp: 1800,
    sellerName: 'Al Noor Auto Parts',
    distanceKm: 2.4,
    rating: 4.8,
    reviewCount: 128,
    updatedAgo: 'Updated 15 min ago',
    category: SparePartCategory.electrical,
    partNumber: 'SP-NGK4-IR',
    condition: 'New',
    position: 'Ignition system',
    description:
        'Laser-iridium spark plugs offering reliable cold starts, smooth idle, and improved fuel efficiency.',
    sellerAddress: 'Nasr City, Cairo',
    sellerHours: 'Open until 10:00 PM',
    icon: Icons.bolt_outlined,
  ),
  SparePartItem(
    id: 'part-4',
    name: 'Car battery 60 Ah',
    brand: 'ACDelco',
    packInfo: '12 V',
    compatibility: 'Fits Elantra 2016–2020',
    priceEgp: 3450,
    sellerName: 'Battery House',
    distanceKm: 4.3,
    rating: 4.6,
    reviewCount: 84,
    updatedAgo: 'Updated 1 hr ago',
    category: SparePartCategory.electrical,
    partNumber: 'BT-ACD60-12',
    condition: 'New',
    position: 'Engine bay',
    description:
        'Maintenance-free 12V 60Ah automotive battery with 18-month warranty and free terminal check.',
    sellerAddress: 'Maadi, Cairo',
    sellerHours: 'Open until 9:30 PM',
    icon: Icons.battery_charging_full_outlined,
  ),
];

/// Default vehicles in My Garage.
const List<GarageVehicle> defaultGarageVehicles = <GarageVehicle>[
  GarageVehicle(
    id: 'veh-1',
    name: 'Toyota Corolla',
    year: 2022,
    fuelType: 'Petrol',
    transmission: 'Automatic',
    plateNumber: 'ABC · 4321',
    odometerKm: 45000,
    isPrimary: true,
  ),
  GarageVehicle(
    id: 'veh-2',
    name: 'Hyundai Elantra',
    year: 2020,
    fuelType: 'Petrol',
    transmission: 'Automatic',
    plateNumber: 'DEF · 7682',
    odometerKm: 62500,
    isPrimary: false,
  ),
];

/// Default maintenance history records for Toyota Corolla.
const List<MaintenanceRecord> defaultMaintenanceRecords = <MaintenanceRecord>[
  MaintenanceRecord(
    id: 'mnt-1',
    serviceType: 'Engine oil & filter',
    dateLabel: '20 Jun 2026',
    odometerKm: 45000,
    workshopName: 'Auto Care Center',
    costEgp: 1650,
    notes: 'Changed synthetic engine oil and OEM oil filter.',
  ),
  MaintenanceRecord(
    id: 'mnt-2',
    serviceType: 'Tyre rotation',
    dateLabel: '02 May 2026',
    odometerKm: 43500,
    workshopName: 'Local tyre service',
    costEgp: 300,
    notes: 'Rotated all 4 tyres and balanced front wheels.',
  ),
];

/// Helper to format integer numbers with comma separators (e.g. 1250 -> 1,250).
String formatWithCommas(int value) {
  final String digits = value.toString();
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    final int remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write(',');
    }
  }
  return buffer.toString();
}
