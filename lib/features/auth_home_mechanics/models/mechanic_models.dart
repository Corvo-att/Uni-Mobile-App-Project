import 'package:material_ui/material_ui.dart';

/// Sample service offered by a workshop or mechanic.
class MechanicServiceItem {
  const MechanicServiceItem({
    required this.name,
    required this.description,
    required this.priceEgp,
    required this.durationLabel,
  });

  final String name;
  final String description;
  final int priceEgp;
  final String durationLabel;
}

/// Customer review shown on the Mechanic Info screen.
class MechanicReview {
  const MechanicReview({
    required this.authorName,
    required this.dateLabel,
    required this.rating,
    required this.comment,
    required this.serviceTag,
    this.isVerifiedVisit = true,
  });

  final String authorName;
  final String dateLabel;
  final double rating;
  final String comment;
  final String serviceTag;
  final bool isVerifiedVisit;
}

/// Representation of a workshop / mechanic provider in the Tsl7tk network.
class MechanicProfile {
  const MechanicProfile({
    required this.id,
    required this.name,
    required this.area,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.distanceKm,
    required this.isOpen,
    required this.hoursSummary,
    required this.isVerified,
    required this.isTopRated,
    required this.isPartner,
    required this.priceLevel,
    required this.phoneNumber,
    required this.about,
    required this.servicesTags,
    required this.specializedBrands,
    required this.highlights,
    required this.services,
    required this.reviews,
    required this.icon,
    this.weeklyHours = const <String, String>{
      'Sat – Wed': '9:00 am – 10:00 pm',
      'Thursday': '9:00 am – 11:00 pm',
      'Friday': '1:00 pm – 10:00 pm',
    },
  });

  final String id;
  final String name;
  final String area;
  final String address;
  final double rating;
  final int reviewCount;
  final double distanceKm;
  final bool isOpen;
  final String hoursSummary;
  final bool isVerified;
  final bool isTopRated;
  final bool isPartner;
  final int priceLevel; // 1 = budget, 2 = standard, 3 = premium
  final String phoneNumber;
  final String about;
  final List<String> servicesTags;
  final List<String> specializedBrands;
  final List<String> highlights;
  final List<MechanicServiceItem> services;
  final List<MechanicReview> reviews;
  final IconData icon;
  final Map<String, String> weeklyHours;
}

/// Arguments passed when navigating to the Email OTP Verification screen.
class OtpVerificationArgs {
  const OtpVerificationArgs({
    required this.email,
    this.isProvider = false,
  });

  final String email;
  final bool isProvider;
}

/// Default active vehicle shown on Home and Mechanics headers.
const String kDefaultActiveVehicle = 'Toyota Corolla (2022)';

/// Default user location shown on Home and Mechanics headers.
const String kDefaultLocation = 'New Cairo, Cairo';

/// Cairo areas available in the location picker bottom sheet.
const List<String> kCairoAreas = <String>[
  'New Cairo, Cairo',
  'Nasr City, Cairo',
  'Maadi, Cairo',
  'Heliopolis, Cairo',
  'Sheikh Zayed, Giza',
  '6th of October, Giza',
  'Dokki, Giza',
];

/// Popular car brands in Egypt for vehicle setup dropdown.
const List<String> kVehicleBrands = <String>[
  'Toyota',
  'Hyundai',
  'Nissan',
  'Kia',
  'Chevrolet',
  'Renault',
  'Mitsubishi',
  'MG',
  'Chery',
  'Volkswagen',
  'Skoda',
  'BMW',
  'Mercedes-Benz',
];

/// Sample service type filter options for the Mechanics page.
const List<String> kMechanicServiceTypes = <String>[
  'All services',
  'Brakes',
  'Engine',
  'AC & Cooling',
  'Oil & Filters',
  'Electrical',
  'Suspension',
  'Diagnostics',
];

/// Curated sample workshops used across Home, Mechanics, and Mechanic Info.
const List<MechanicProfile> kSampleMechanics = <MechanicProfile>[
  MechanicProfile(
    id: 'mech-1',
    name: 'Auto Care Center',
    area: 'New Cairo',
    address: 'Cairo, New Cairo, 90th Street North, Plot 14',
    rating: 4.8,
    reviewCount: 328,
    distanceKm: 2.4,
    isOpen: true,
    hoursSummary: 'Open · Closes 10:00 pm',
    isVerified: true,
    isTopRated: true,
    isPartner: true,
    priceLevel: 2,
    phoneNumber: '+20 100 555 0142',
    about:
        'A full-service mechanical center serving New Cairo drivers with certified technicians, computer diagnostics, and genuine spare parts. Every repair comes with a written quote and warranty.',
    servicesTags: <String>['Oil & Filters', 'Brakes', 'Engine', 'AC & Cooling'],
    specializedBrands: <String>['Toyota', 'Hyundai', 'Nissan', 'Kia', 'MG'],
    highlights: <String>[
      'Genuine OEM parts available',
      '6-month workmanship warranty',
      'Air-conditioned waiting lounge',
      'Card & cash accepted',
    ],
    icon: Icons.build_outlined,
    services: <MechanicServiceItem>[
      MechanicServiceItem(
        name: 'Full synthetic oil & filter change',
        description: '4L synthetic oil, OEM filter, and 18-point safety check.',
        priceEgp: 1650,
        durationLabel: '45 min',
      ),
      MechanicServiceItem(
        name: 'Front brake pads replacement',
        description: 'Pad swap, rotor inspection, and brake fluid top-up.',
        priceEgp: 850,
        durationLabel: '60 min',
      ),
      MechanicServiceItem(
        name: 'Computer engine diagnostics',
        description: 'Full OBD-II scan, fault report, and technician review.',
        priceEgp: 450,
        durationLabel: '30 min',
      ),
      MechanicServiceItem(
        name: 'AC gas refill & leak test',
        description: 'R134a recharge, pressure check, and cabin filter check.',
        priceEgp: 700,
        durationLabel: '50 min',
      ),
    ],
    reviews: <MechanicReview>[
      MechanicReview(
        authorName: 'Omar Hassan',
        dateLabel: '12 Dec 2026',
        rating: 5.0,
        comment:
            'Transparent pricing before starting the job. Finished my Corolla 40,000 km service right on schedule.',
        serviceTag: 'Oil & Filters',
      ),
      MechanicReview(
        authorName: 'Nadia Samir',
        dateLabel: '03 Dec 2026',
        rating: 4.5,
        comment:
            'Clean waiting area and friendly team. They showed me the worn brake pads before replacing them.',
        serviceTag: 'Brakes',
      ),
      MechanicReview(
        authorName: 'Karim Adel',
        dateLabel: '21 Nov 2026',
        rating: 5.0,
        comment:
            'Fixed an AC cooling leak other shops missed. Very reassuring experience.',
        serviceTag: 'AC & Cooling',
      ),
    ],
  ),
  MechanicProfile(
    id: 'mech-2',
    name: 'El Nasr Auto Service',
    area: 'Nasr City',
    address: 'Cairo, Nasr City, Mostafa El Nahas St., Building 28',
    rating: 4.6,
    reviewCount: 233,
    distanceKm: 4.2,
    isOpen: true,
    hoursSummary: 'Open · Closes 11:00 pm',
    isVerified: true,
    isTopRated: true,
    isPartner: true,
    priceLevel: 2,
    phoneNumber: '+20 100 442 0198',
    about:
        'Family-run repair workshop specializing in Japanese and Korean sedans. Known for fast turnaround on suspension, brakes, and periodic maintenance.',
    servicesTags: <String>['Suspension', 'Brakes', 'Diagnostics', 'Electrical'],
    specializedBrands: <String>['Toyota', 'Hyundai', 'Kia', 'Mitsubishi'],
    highlights: <String>[
      'Same-day brake & suspension service',
      'Digital inspection photos via chat',
      'Transparent upfront estimates',
    ],
    icon: Icons.car_repair_outlined,
    services: <MechanicServiceItem>[
      MechanicServiceItem(
        name: 'Suspension & steering check',
        description: 'Shocks, bushings, tie rods, and wheel alignment check.',
        priceEgp: 550,
        durationLabel: '45 min',
      ),
      MechanicServiceItem(
        name: 'Battery & alternator test',
        description: 'Load test, terminal cleaning, and charging diagnostics.',
        priceEgp: 250,
        durationLabel: '20 min',
      ),
      MechanicServiceItem(
        name: 'Periodic 60,000 km inspection',
        description: 'Belts, fluids, brakes, spark plugs, and full scan.',
        priceEgp: 1950,
        durationLabel: '90 min',
      ),
    ],
    reviews: <MechanicReview>[
      MechanicReview(
        authorName: 'Tarek Mahmoud',
        dateLabel: '09 Dec 2026',
        rating: 4.5,
        comment:
            'Fast suspension repair and fair labor fees. Easy to find near Mostafa El Nahas.',
        serviceTag: 'Suspension',
      ),
      MechanicReview(
        authorName: 'Salma Fathy',
        dateLabel: '28 Nov 2026',
        rating: 5.0,
        comment:
            'Great electrical diagnostics — solved my dashboard warning light in under an hour.',
        serviceTag: 'Electrical',
      ),
    ],
  ),
  MechanicProfile(
    id: 'mech-3',
    name: 'Cairo Masters Workshop',
    area: 'Maadi',
    address: 'Cairo, Maadi, Road 9, Near Degla Square',
    rating: 4.5,
    reviewCount: 184,
    distanceKm: 5.8,
    isOpen: true,
    hoursSummary: 'Open · Closes 9:00 pm',
    isVerified: true,
    isTopRated: false,
    isPartner: true,
    priceLevel: 3,
    phoneNumber: '+20 122 310 0876',
    about:
        'Modern diagnostic bay equipped for European and hybrid vehicles. Focused on precision troubleshooting, transmission care, and factory-spec servicing.',
    servicesTags: <String>['Engine', 'Diagnostics', 'Electrical', 'AC & Cooling'],
    specializedBrands: <String>['Volkswagen', 'Skoda', 'BMW', 'Mercedes-Benz'],
    highlights: <String>[
      'Dealer-level diagnostic scanners',
      '12-month warranty on engine work',
      'Scheduled pickup & drop-off',
    ],
    icon: Icons.precision_manufacturing_outlined,
    services: <MechanicServiceItem>[
      MechanicServiceItem(
        name: 'Advanced European diagnostics',
        description: 'Full ECU scan, live sensor data, and repair roadmap.',
        priceEgp: 650,
        durationLabel: '40 min',
      ),
      MechanicServiceItem(
        name: 'Transmission fluid service',
        description: 'Automatic gearbox fluid drain, filter check, and refill.',
        priceEgp: 2400,
        durationLabel: '90 min',
      ),
    ],
    reviews: <MechanicReview>[
      MechanicReview(
        authorName: 'Youssef Nabil',
        dateLabel: '05 Dec 2026',
        rating: 4.5,
        comment:
            'Slightly pricier than local shops, but worth it for German cars. Very thorough.',
        serviceTag: 'Diagnostics',
      ),
    ],
  ),
  MechanicProfile(
    id: 'mech-4',
    name: 'Heliopolis Quick Fix',
    area: 'Heliopolis',
    address: 'Cairo, Heliopolis, Al Merghani St., No. 64',
    rating: 4.2,
    reviewCount: 112,
    distanceKm: 6.5,
    isOpen: false,
    hoursSummary: 'Closed · Opens 9:00 am',
    isVerified: true,
    isTopRated: false,
    isPartner: false,
    priceLevel: 1,
    phoneNumber: '+20 111 600 0432',
    about:
        'Everyday express maintenance garage offering quick oil changes, brake pads, battery swaps, and tire rotations at budget-friendly rates.',
    servicesTags: <String>['Oil & Filters', 'Brakes', 'Electrical'],
    specializedBrands: <String>['Chevrolet', 'Renault', 'Nissan', 'Chery'],
    highlights: <String>[
      'Budget-friendly labor rates',
      'Walk-ins welcome',
      'Genuine & aftermarket part options',
    ],
    icon: Icons.handyman_outlined,
    services: <MechanicServiceItem>[
      MechanicServiceItem(
        name: 'Express oil & filter change',
        description: 'Standard oil change with quick tire pressure check.',
        priceEgp: 1100,
        durationLabel: '30 min',
      ),
      MechanicServiceItem(
        name: 'Rear brake shoe adjustment',
        description: 'Inspection, cleaning, and handbrake adjustment.',
        priceEgp: 400,
        durationLabel: '35 min',
      ),
    ],
    reviews: <MechanicReview>[
      MechanicReview(
        authorName: 'Hany Lotfy',
        dateLabel: '18 Nov 2026',
        rating: 4.0,
        comment: 'Good prices for quick maintenance and honest advice.',
        serviceTag: 'Oil & Filters',
      ),
    ],
  ),
];
