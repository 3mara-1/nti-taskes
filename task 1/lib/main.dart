import 'package:flutter/material.dart';
import 'package:learn2/feature/view/screens/Hom.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doctor List App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home:  Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Data Model
// class Doctor {
//   final String name;
//   final String speciality;
//   final String imageUrl;
//   final double rating;
//   final int reviewCount;
//   bool isFavorite;

//   Doctor({
//     required this.name,
//     required this.speciality,
//     required this.imageUrl,
//     required this.rating,
//     required this.reviewCount,
//     this.isFavorite = false,
//   });
// }

// // Styles Class
// class AppStyles {
//   static const double cardRadius = 16.0;
//   static const double imageRadius = 12.0;
//   static const double cardPadding = 16.0;
//   static const double spacing = 16.0;
  
//   static const Color primaryGreen = Color(0xFF10B981);
//   static const Color favoriteRed = Color(0xFFEF4444);
//   static const Color textPrimary = Color(0xFF1E1E1E);
//   static const Color textSecondary = Color(0xFF6B7280);
//   static const Color textTertiary = Color(0xFF9CA3AF);
//   static const Color starColor = Color(0xFFFFC107);
//   static const Color backgroundColor = Color(0xFFF8F9FA);
  
//   static const TextStyle nameStyle = TextStyle(
//     fontSize: 18,
//     fontWeight: FontWeight.w600,
//     color: textPrimary,
//   );
  
//   static const TextStyle specialityStyle = TextStyle(
//     fontSize: 14,
//     color: textSecondary,
//     fontWeight: FontWeight.w400,
//   );
  
//   static const TextStyle ratingStyle = TextStyle(
//     fontSize: 14,
//     fontWeight: FontWeight.w600,
//     color: textPrimary,
//   );
  
//   static const TextStyle reviewStyle = TextStyle(
//     fontSize: 12,
//     color: textTertiary,
//     fontWeight: FontWeight.w400,
//   );
  
//   static const TextStyle availableStyle = TextStyle(
//     fontSize: 12,
//     color: textSecondary,
//     fontWeight: FontWeight.w400,
//   );
  
//   static const TextStyle timeStyle = TextStyle(
//     fontSize: 14,
//     fontWeight: FontWeight.w600,
//     color: textPrimary,
//   );
  
//   static const TextStyle buttonStyle = TextStyle(
//     fontSize: 14,
//     fontWeight: FontWeight.w600,
//   );
// }

// // Data Provider
// class DoctorData {
//   static List<Doctor> getDoctors() {
//     return [
//       Doctor(
//         name: 'Dr. Shruti Kedia',
//         speciality: 'Upasak Clinic',
//         imageUrl: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&h=150&fit=crop&crop=face',
//         rating: 4.5,
//         reviewCount: 1234,
//         isFavorite: true,
//       ),
//       Doctor(
//         name: 'Dr. Watamaniuk',
//         speciality: 'Upasak Clinic',
//         imageUrl: 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=150&h=150&fit=crop&crop=face',
//         rating: 4.2,
//         reviewCount: 1234,
//         isFavorite: false,
//       ),
//       Doctor(
//         name: 'Dr. Crownover',
//         speciality: 'Dallas Dentist',
//         imageUrl: 'https://images.unsplash.com/photo-1582750433449-648ed127bb54?w=150&h=150&fit=crop&crop=face',
//         rating: 4.8,
//         reviewCount: 1834,
//         isFavorite: true,
//       ),
//       Doctor(
//         name: 'Dr. Balestra',
//         speciality: 'Upasak Clinic',
//         imageUrl: 'https://images.unsplash.com/photo-1594824388647-82744c5779f3?w=150&h=150&fit=crop&crop=face',
//         rating: 4.3,
//         reviewCount: 1234,
//         isFavorite: false,
//       ),
//     ];
//   }
// }

// class DoctorListScreen extends StatefulWidget {
//   const DoctorListScreen({Key? key}) : super(key: key);

//   @override
//   State<DoctorListScreen> createState() => _DoctorListScreenState();
// }

// class _DoctorListScreenState extends State<DoctorListScreen> {
//   late List<Doctor> doctors;

//   @override
//   void initState() {
//     super.initState();
//     doctors = DoctorData.getDoctors();
//   }

//   void _toggleFavorite(int index) {
//     setState(() {
//       doctors[index].isFavorite = !doctors[index].isFavorite;
//     });
//   }

//   void _bookAppointment(Doctor doctor) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Booking appointment with ${doctor.name}'),
//         backgroundColor: AppStyles.primaryGreen,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppStyles.backgroundColor,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text(
//           'Find Doctors',
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 20,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(AppStyles.cardPadding),
//         itemCount: doctors.length,
//         itemBuilder: (context, index) {
//           return DoctorCard(
//             doctor: doctors[index],
//             onFavoriteToggle: () => _toggleFavorite(index),
//             onBook: () => _bookAppointment(doctors[index]),
//           );
//         },
//       ),
//     );
//   }
// }

// class DoctorCard extends StatelessWidget {
//   final Doctor doctor;
//   final VoidCallback onFavoriteToggle;
//   final VoidCallback onBook;

//   const DoctorCard({
//     Key? key,
//     required this.doctor,
//     required this.onFavoriteToggle,
//     required this.onBook,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: AppStyles.spacing),
//       padding: const EdgeInsets.all(AppStyles.cardPadding),
//       decoration: _buildCardDecoration(),
//       child: Column(
//         children: [
//           _buildDoctorInfo(),
//           const SizedBox(height: AppStyles.spacing),
//           _buildBookingSection(),
//         ],
//       ),
//     );
//   }

//   BoxDecoration _buildCardDecoration() {
//     return BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(AppStyles.cardRadius),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.05),
//           spreadRadius: 0,
//           blurRadius: 20,
//           offset: const Offset(0, 4),
//         ),
//       ],
//     );
//   }

//   Widget _buildDoctorInfo() {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildDoctorImage(),
//         const SizedBox(width: 12),
//         Expanded(child: _buildDoctorDetails()),
//         _buildFavoriteButton(),
//       ],
//     );
//   }

//   Widget _buildDoctorImage() {
//     return Container(
//       width: 60,
//       height: 60,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(AppStyles.imageRadius),
//         image: DecorationImage(
//           image: NetworkImage(doctor.imageUrl),
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }

//   Widget _buildDoctorDetails() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(doctor.name, style: AppStyles.nameStyle),
//         const SizedBox(height: 4),
//         Text(doctor.speciality, style: AppStyles.specialityStyle),
//         const SizedBox(height: 12),
//         _buildRatingRow(),
//       ],
//     );
//   }

//   Widget _buildRatingRow() {
//     return Row(
//       children: [
//         const Icon(Icons.star, size: 16, color: AppStyles.starColor),
//         const SizedBox(width: 4),
//         Text(doctor.rating.toString(), style: AppStyles.ratingStyle),
//         const SizedBox(width: 6),
//         Text('(${doctor.reviewCount})', style: AppStyles.reviewStyle),
//       ],
//     );
//   }

//   Widget _buildFavoriteButton() {
//     return GestureDetector(
//       onTap: onFavoriteToggle,
//       child: Container(
//         padding: const EdgeInsets.all(8),
//         child: Icon(
//           doctor.isFavorite ? Icons.favorite : Icons.favorite_border,
//           color: doctor.isFavorite ? AppStyles.favoriteRed : AppStyles.textTertiary,
//           size: 22,
//         ),
//       ),
//     );
//   }

//   Widget _buildBookingSection() {
//     return Row(
//       children: [
//         Expanded(child: _buildAvailabilityInfo()),
//         _buildBookButton(),
//       ],
//     );
//   }

//   Widget _buildAvailabilityInfo() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Next Available', style: AppStyles.availableStyle),
//         const SizedBox(height: 4),
//         const Text('10:00 AM tomorrow', style: AppStyles.timeStyle),
//       ],
//     );
//   }

//   Widget _buildBookButton() {
//     return ElevatedButton(
//       onPressed: onBook,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppStyles.primaryGreen,
//         foregroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppStyles.imageRadius),
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//         elevation: 0,
//         shadowColor: Colors.transparent,
//       ),
//       child: const Text('Book Now', style: AppStyles.buttonStyle),
//     );
//   }
// }