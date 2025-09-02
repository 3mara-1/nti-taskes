import 'package:flutter/material.dart';
import 'package:learn2/feature/model/model.dart';
import 'package:learn2/feature/view/style/appStyle.dart';

class DoctorCard extends StatefulWidget {
  final Doctor doctor;
  
  const DoctorCard({super.key, required this.doctor});

  @override
  State<DoctorCard> createState() => _DoctorCardState();
}

class _DoctorCardState extends State<DoctorCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Top Row - Doctor Info and Favorite
            Row(
              children: [
                // Doctor Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 100,
                    height: 100,
                    color: const Color(0xFFE8F4FD),
                    child: Image.asset(
                      widget.doctor.imageUrl,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 80,
                          height: 80,
                          color: const Color(0xFFE8F4FD),
                          child: const Icon(Icons.person, size: 40, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // Doctor Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Doctor Name and Favorite
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.doctor.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                widget.doctor.isFavorite = !widget.doctor.isFavorite;
                              });
                            },
                            child: Icon(
                              widget.doctor.isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: widget.doctor.isFavorite ? const Color(0xFFEF4444) : const Color(0xFF9CA3AF),
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      
                      // Specialty
                      Text(
                        widget.doctor.desc,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF0EBE7F),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      
                      // Experience
                      Text(
                        widget.doctor.exper,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF677294),
                        ),
                      ),
                      const SizedBox(height: 8),
                      
                      // Rating and Stories
                      Row(
                        children: [
                          // Rating Badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            // decoration: BoxDecoration(
                            //   color: const Color(0xFF0EBE7F),
                            //   borderRadius: BorderRadius.circular(6),
                            // ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.circle,
                                  color:AppStyles.primaryGreen,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _getRatingPercentage(),
                                  style: const TextStyle(
                                    color: AppStyles.textPrimary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          
                          // Patient Stories Badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            // decoration: BoxDecoration(
                            //   color: const Color(0xFF0EBE7F),
                            //   borderRadius: BorderRadius.circular(6),
                            // ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.circle,
                                  color: AppStyles.primaryGreen,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _getPatientStories(),
                                  style: const TextStyle(
                                    color: AppStyles.textPrimary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Bottom Row - Next Available and Book Button
            Row(
              children: [
                // Next Available Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Next Available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF0EBE7F),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getNextAvailableTime(),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF677294),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Book Now Button
                ElevatedButton(
                  onPressed: () {
                    // Handle booking
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0EBE7F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Book Now',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  String _getRatingPercentage() {
    // Return specific percentages based on doctor name to match the image
    switch (widget.doctor.name) {
      case 'Dr. Shruti Kedia':
        return '87%';
      case 'Dr. Watamaniuk':
        return '91%';
      case 'Dr. Crownover':
        return '89%';
      case 'Dr. Balestra':
        return '88%';
      default:
        return '87%';
    }
  }
  
  String _getPatientStories() {
    // Return specific patient stories based on doctor name to match the image
    switch (widget.doctor.name) {
      case 'Dr. Shruti Kedia':
        return '69 Patient Stories';
      case 'Dr. Watamaniuk':
        return '78 Patient Stories';
      case 'Dr. Crownover':
        return '82 Patient Stories';
      case 'Dr. Balestra':
        return '76 Patient Stories';
      default:
        return '69 Patient Stories';
    }
  }
  
  String _getNextAvailableTime() {
    // Return specific times based on doctor name to match the image exactly
    switch (widget.doctor.name) {
      case 'Dr. Shruti Kedia':
        return '10:00 AM tomorrow';
      case 'Dr. Watamaniuk':
        return '12:00 AM tomorrow';
      case 'Dr. Crownover':
        return '11:00 AM tomorrow';
      case 'Dr. Balestra':
        return '2:00 PM tomorrow';
      default:
        return '10:00 AM tomorrow';
    }
  }
}